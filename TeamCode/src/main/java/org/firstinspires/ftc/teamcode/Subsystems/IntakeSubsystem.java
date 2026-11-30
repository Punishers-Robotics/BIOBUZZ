package org.firstinspires.ftc.teamcode.Subsystems;

import com.qualcomm.hardware.rev.Rev2mDistanceSensor;
import com.qualcomm.robotcore.hardware.DcMotorEx;
import com.seattlesolvers.solverslib.command.SubsystemBase;

import org.firstinspires.ftc.robotcore.external.navigation.DistanceUnit;
import org.firstinspires.ftc.teamcode.Common.MyRobot;

public class IntakeSubsystem extends SubsystemBase {
    private static final double STOP_DISTANCE_INCHES = 5;

    DcMotorEx intakeMotor;
    Rev2mDistanceSensor distanceSensor;
    MyRobot robot;
    public IntakeSubsystem(MyRobot robot){
        this.robot = robot;
        intakeMotor = robot.hardwareMap().get(DcMotorEx.class,"intakeMotor");
        distanceSensor = robot.hardwareMap().get(Rev2mDistanceSensor.class, "distanceSensor");
    }
    public void startIntakeMotor(){
        if (distanceSensor.getDistance(DistanceUnit.INCH) < STOP_DISTANCE_INCHES) {
            stopIntakeMotor();
            return;
        }
        intakeMotor.setPower(0.9);
    }

    public void startIntakeMotorForShooting() {
        intakeMotor.setPower(0.9);
    }
    public void stopIntakeMotor(){
        intakeMotor.setPower(0);
    }

}
