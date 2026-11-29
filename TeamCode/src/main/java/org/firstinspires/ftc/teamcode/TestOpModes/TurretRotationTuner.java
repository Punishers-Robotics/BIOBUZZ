package org.firstinspires.ftc.teamcode.TestOpModes;

import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;
import com.qualcomm.robotcore.hardware.DcMotor;
import com.qualcomm.robotcore.hardware.DcMotorEx;
import com.qualcomm.robotcore.hardware.DcMotorSimple;
import com.seattlesolvers.solverslib.controller.PIDController;
@TeleOp
public class TurretRotationTuner extends OpMode {
    DcMotorEx turretRotationMotor;

    @Override
    public void init() {
        turretRotationMotor = hardwareMap.get(DcMotorEx.class, "turretRotationMotor");
        turretRotationMotor.setMode(DcMotor.RunMode.STOP_AND_RESET_ENCODER);
        turretRotationMotor.setZeroPowerBehavior(DcMotor.ZeroPowerBehavior.BRAKE);
        turretRotationMotor.setDirection(DcMotorSimple.Direction.FORWARD);
        turretRotationMotor.setMode(DcMotor.RunMode.RUN_WITHOUT_ENCODER);
    }

    @Override
    public void loop() {
        telemetry.addData("Ticks", turretRotationMotor.getCurrentPosition());
        telemetry.update();
    }
}