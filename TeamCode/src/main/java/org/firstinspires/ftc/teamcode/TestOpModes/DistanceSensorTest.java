package org.firstinspires.ftc.teamcode.TestOpModes;

import com.pedropathing.math.Pose;
import com.qualcomm.hardware.rev.Rev2mDistanceSensor;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;
import com.seattlesolvers.solverslib.command.CommandScheduler;

import org.firstinspires.ftc.robotcore.external.navigation.DistanceUnit;
import org.firstinspires.ftc.teamcode.Commands.AutoIntakeCommand;
import org.firstinspires.ftc.teamcode.Commands.ManualDriveCommand;
import org.firstinspires.ftc.teamcode.Commands.ManualDriveFollowerCommand;
import org.firstinspires.ftc.teamcode.Common.MyRobot;
import org.firstinspires.ftc.teamcode.Subsystems.FollowerSubsystem;

@TeleOp
public class DistanceSensorTest extends OpMode {

    MyRobot robot;
    Rev2mDistanceSensor distanceSensor;
    @Override
    public void init() {

        robot = new MyRobot(this);
        robot.followerSubsystem.follower.setPose(new Pose(81, 9, Math.toRadians(90)));

        robot.followerSubsystem.follower.manual(0, 0, 0);
        distanceSensor = hardwareMap.get(Rev2mDistanceSensor.class, "distanceSensor");
        CommandScheduler.getInstance().setDefaultCommand(robot.followerSubsystem, new ManualDriveFollowerCommand(robot));
        CommandScheduler.getInstance().setDefaultCommand(robot.intakeSubsystem, new AutoIntakeCommand(robot));

    }

    @Override
    public void loop() {
        CommandScheduler.getInstance().run();
        double distance1ToArtifact = distanceSensor.getDistance(DistanceUnit.INCH);
        telemetry.addData("Distance reading", distance1ToArtifact);
        telemetry.update();
    }
}
