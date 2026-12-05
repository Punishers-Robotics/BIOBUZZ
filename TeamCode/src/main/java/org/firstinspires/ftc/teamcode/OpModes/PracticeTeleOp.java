package org.firstinspires.ftc.teamcode.OpModes;

import com.pedropathing.follower.Follower;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;
import com.seattlesolvers.solverslib.command.CommandScheduler;
import com.seattlesolvers.solverslib.command.button.Trigger;

import org.firstinspires.ftc.teamcode.Commands.AutoIntakeCommand;
import org.firstinspires.ftc.teamcode.Commands.DriverAutoAimAdjustmentCommand;
import org.firstinspires.ftc.teamcode.Commands.ManualDriveFollowerCommand;
import org.firstinspires.ftc.teamcode.Commands.ShootCommand;
import org.firstinspires.ftc.teamcode.Common.MatchState;
import org.firstinspires.ftc.teamcode.Common.MyRobot;

@TeleOp(name = "PracticeTeleOp")
public class PracticeTeleOp extends OpMode {

    private MyRobot robot;

    Follower follower;
    @Override
    public void init() {
        robot = new MyRobot(this);

        robot.followerSubsystem.follower.manual(0, 0, 0);

        new Trigger(() -> gamepad1.right_bumper)
                .whileActiveOnce(new ShootCommand(robot));

        new Trigger(() -> gamepad2.dpad_right)
                .whileActiveOnce(new DriverAutoAimAdjustmentCommand(robot, true));

        new Trigger(() -> gamepad2.dpad_left)
                .whileActiveOnce(new DriverAutoAimAdjustmentCommand(robot, false));

//        new Trigger(() -> gamepad1.dpad_down)
//                .whileActiveOnce(new SetFlowerServoOpen(robot));
//
//        new Trigger(() -> gamepad1.dpad_up)
//                .whileActiveOnce(new SetFlowerServoClose(robot));

        CommandScheduler.getInstance().setDefaultCommand(robot.followerSubsystem, new ManualDriveFollowerCommand(robot));
        CommandScheduler.getInstance().setDefaultCommand(robot.intakeSubsystem, new AutoIntakeCommand(robot));
    }

    @Override
    public void init_loop() {
        MatchState.getInstance().initializeForMatchWithGamepad(robot);
        follower = robot.followerSubsystem.follower;
        follower.setPose(MatchState.getInstance().getStartingPose());
    }


    @Override
    public void loop() {
        CommandScheduler.getInstance().run();
        robot.telemetry().addData("Heading reading", robot.followerSubsystem.follower.pose().heading());
        robot.telemetry().addData("X reading", robot.followerSubsystem.follower.pose().x());
        robot.telemetry().addData("Y reading", robot.followerSubsystem.follower.pose().y());
        robot.telemetry().update();
    }

    @Override
    public void stop() {
        CommandScheduler.getInstance().reset();
    }
}
