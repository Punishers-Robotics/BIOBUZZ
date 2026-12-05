package org.firstinspires.ftc.teamcode.OpModes;

import com.pedropathing.follower.Follower;
import com.qualcomm.robotcore.eventloop.opmode.Autonomous;
import com.qualcomm.robotcore.eventloop.opmode.LinearOpMode;
import com.seattlesolvers.solverslib.command.CommandScheduler;
import com.seattlesolvers.solverslib.command.ParallelDeadlineGroup;
import com.seattlesolvers.solverslib.command.SequentialCommandGroup;
import com.seattlesolvers.solverslib.command.WaitCommand;

import org.firstinspires.ftc.teamcode.Commands.AutoIntakeCommand;
import org.firstinspires.ftc.teamcode.Commands.ResetRobotForTeleOpCommand;
import org.firstinspires.ftc.teamcode.Commands.ShootCommand;
import org.firstinspires.ftc.teamcode.Common.FieldPose;
import org.firstinspires.ftc.teamcode.Common.MatchState;
import org.firstinspires.ftc.teamcode.Common.MyRobot;
import org.firstinspires.ftc.teamcode.Common.PathManager;

@Autonomous
public class AutoExcellence extends LinearOpMode {

    MyRobot robot;
    Follower follower;
    private long SHOOTING_WAIT_TIME = 700;

    long WITHTIMEOUTPATHTOGATEINTAKE = 1500;
    long WAITTOSHOOT = 700;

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
                                new WaitCommand(30000),
                                new SequentialCommandGroup(
                                    new WaitCommand(WAITTOSHOOT),
                                    new ShootCommand(robot),
                                    pathManager.createFollowPathCommand(FieldPose.leaveRightWallStart()).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    pathManager.createFollowPathCommand(FieldPose.gardenPickup()).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    pathManager.createFollowPathCommand(FieldPose.gardenIntake()).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    pathManager.createFollowPathCommandWithPower(FieldPose.gardenPickup(), 0.7).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    pathManager.createFollowPathCommand(FieldPose.extraPickup()).withTimeout(3000),
                                    new WaitCommand(WAITTOSHOOT),
                                    new ShootCommand(robot),
                                    pathManager.createFollowPathCommand(FieldPose.extraIntake()).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    pathManager.createFollowPathCommand(FieldPose.extraPickup()).withTimeout(WITHTIMEOUTPATHTOGATEINTAKE),
                                    new WaitCommand(WAITTOSHOOT),
                                    new ShootCommand(robot),
                                    pathManager.createFollowPathCommand(FieldPose.prePark()),
                                    pathManager.createFollowPathCommand(FieldPose.park())
                                )
                        ),
                        new ResetRobotForTeleOpCommand(robot)
                )
        );

        CommandScheduler.getInstance().setDefaultCommand(robot.intakeSubsystem, new AutoIntakeCommand(robot));

        waitForStart();

        while (opModeIsActive()) {
            CommandScheduler.getInstance().run();
        }
    }
}