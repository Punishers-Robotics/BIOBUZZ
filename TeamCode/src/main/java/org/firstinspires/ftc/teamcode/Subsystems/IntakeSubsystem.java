package org.firstinspires.ftc.teamcode.Subsystems;

import com.qualcomm.hardware.rev.Rev2mDistanceSensor;
import com.qualcomm.robotcore.hardware.DcMotorEx;
import com.seattlesolvers.solverslib.command.SubsystemBase;

import org.firstinspires.ftc.robotcore.external.navigation.DistanceUnit;
import org.firstinspires.ftc.teamcode.Common.MyRobot;

public class IntakeSubsystem extends SubsystemBase {

    DcMotorEx intakeMotor;
    MyRobot robot;
    public IntakeSubsystem(MyRobot robot){
        this.robot = robot;
        intakeMotor = robot.hardwareMap().get(DcMotorEx.class,"intakeMotor");
    }

    public void startIntakeMotorForShooting() {
        intakeMotor.setPower(0.9);
    }
    public void stopIntakeMotor(){
        intakeMotor.setPower(0);
    }

}
