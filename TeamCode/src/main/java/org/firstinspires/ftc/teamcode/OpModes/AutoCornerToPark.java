package org.firstinspires.ftc.teamcode.OpModes;

import com.pedropathing.follower.Follower;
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

public class AutoCornerToPark extends LinearOpMode {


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
                                        new WaitCommand(25000),
                                        pathManager.createFollowPathCommandWithPower(FieldPose.cornerPark(), 0.7)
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
