package org.firstinspires.ftc.teamcode.OpModes;

import com.pedropathing.follower.Follower;
import com.pedropathing.math.Pose;
import com.qualcomm.robotcore.eventloop.opmode.Autonomous;
import com.qualcomm.robotcore.eventloop.opmode.LinearOpMode;
import com.seattlesolvers.solverslib.command.CommandScheduler;
import com.seattlesolvers.solverslib.command.ParallelDeadlineGroup;
import com.seattlesolvers.solverslib.command.SequentialCommandGroup;
import com.seattlesolvers.solverslib.command.WaitCommand;

import org.firstinspires.ftc.teamcode.Commands.AutoIntakeCommand;
import org.firstinspires.ftc.teamcode.Commands.ResetRobotForTeleOpCommand;
import org.firstinspires.ftc.teamcode.Commands.ShootCommand;
import org.firstinspires.ftc.teamcode.Common.AutoStartPosition;
import org.firstinspires.ftc.teamcode.Common.FieldPose;
import org.firstinspires.ftc.teamcode.Common.MatchState;
import org.firstinspires.ftc.teamcode.Common.MyRobot;
import org.firstinspires.ftc.teamcode.Common.PathManager;

@Autonomous
public class AutoExcellence extends LinearOpMode {

    MyRobot robot;
    Follower follower;
    private long SHOOTING_WAIT_TIME = 700;

    long WAITGATEINTAKE = 500;
    long WITHTIMEOUTPATHTOGATEINTAKE = 1850;
    long WAITTOSHOOT = 200;

    @Override
    public void runOpMode() throws InterruptedException {
        robot = new MyRobot(this);
        robot.useFixedTurret = false;

        while (!isStarted()) {
            MatchState.getInstance().initializeForMatchWithGamepad(robot);
        }

        follower = robot.followerSubsystem.follower;
        follower.setPose(MatchState.getInstance().getStartingPose());

        PathManager pathManager = new PathManager(robot, MatchState.getInstance().getStartingPose());

        CommandScheduler.getInstance().schedule(
                new SequentialCommandGroup(
                        new ParallelDeadlineGroup(
                                new WaitCommand(33000),
                                new SequentialCommandGroup(

                                        pathManager.createFollowPathCommandWithPower(this.getInitialScorePose(), 0.67),
                                        new WaitCommand(500),
                                        new ShootCommand(robot),

                                        pathManager.createFollowPathCommand(FieldPose.gardenPickup()),
                                        pathManager.createFollowPathCommand(FieldPose.leftShootingPose()),


                                        pathManager.createFollowPathCommand(FieldPose.leftFlowerIntake()),
                                        new ShootCommand(robot),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.emptyClassifier(), 1, new Pose(15.6, 55.5))
                                                .withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                        new WaitCommand(WAITGATEINTAKE),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.scoreNearGoalFar(), 1, new Pose(15.6, 55.5)),
                                        new ShootCommand(robot),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.emptyClassifier(), 1, new Pose(15.6, 55.5))
                                                .withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                        new WaitCommand(WAITGATEINTAKE),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.scoreNearGoalFar(), 1, new Pose(15.6, 55.5)),
                                        new ShootCommand(robot),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.emptyClassifier(), 1, new Pose(15.6, 55.5))
                                                .withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                        new WaitCommand(WAITGATEINTAKE),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.scoreNearGoalFar(), 1, new Pose(15.6, 55.5)),
                                        new ShootCommand(robot),

                                        pathManager.createFollowPathCommandWithPower(FieldPose.ppgIntake(), 1),

                                        pathManager.createFollowPathCommandWithPower(FieldPose.scoreNearGoalFar(), 1),
                                        new ShootCommand(robot),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.emptyClassifier(), 1, new Pose(15.6, 55.5))
                                                .withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                        new WaitCommand(WAITGATEINTAKE),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.scoreNearGoalFar(), 1, new Pose(15.6, 55.5)),
                                        new ShootCommand(robot),

                                        pathManager.createFollowCurveCommandWithPower(FieldPose.emptyClassifier(), 1, new Pose(15.6, 55.5))
                                                .withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                        new WaitCommand(WAITGATEINTAKE),

                                        new ParallelDeadlineGroup(
                                                pathManager.createFollowPathCommandWithPower(FieldPose.scoreEndOfAutoNear(), 1),
                                                new SequentialCommandGroup(
                                                        new WaitCommand(920),
                                                        new ShootCommand(robot)
                                                )
                                        )

                                )
                        ),
                        new ResetRobotForTeleOpCommand(robot)
                )
        );

        CommandScheduler.getInstance().setDefaultCommand(robot.intakeSubsystem, new AutoIntakeCommand(robot));

        waitForStart();

        while (opModeIsActive()) {
            CommandScheduler.getInstance().run();
            telemetry.addData("getInitialScorePose", this.getInitialScorePose());
            telemetry.update();
        }
    }

    private Pose getInitialScorePose(){
        Pose initialScoringFieldPose;

        if (MatchState.getInstance().getAutoStartPosition() == AutoStartPosition.NearToGoal){
            initialScoringFieldPose = FieldPose.scoreNearGoal();
        }
        else{
            initialScoringFieldPose = FieldPose.scoreFarFromGoal();
        }

        return initialScoringFieldPose;
    }
}