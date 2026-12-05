package org.firstinspires.ftc.teamcode.Commands;

import com.qualcomm.robotcore.util.ElapsedTime;
import com.seattlesolvers.solverslib.command.CommandBase;

import org.firstinspires.ftc.teamcode.Common.MyRobot;
import org.firstinspires.ftc.teamcode.Subsystems.TransferSubsystem;

public class ShootCommand extends CommandBase {
    MyRobot robot;
    ElapsedTime timer = new ElapsedTime();
    private double SHOOTING_DURATION = 0.8;

    TransferSubsystem transferSubsystem;
    public ShootCommand(MyRobot robot){
        this.robot = robot;
        transferSubsystem = robot.transferSubsystem;
        addRequirements(transferSubsystem);
    }

    @Override
    public void initialize() {
        timer.reset();
    }
    @Override
    public void execute() {
        robot.isShooting = true;
        transferSubsystem.setTransferMotor();
    }

    @Override
    public void end(boolean interrupted) {
        robot.isShooting = false;
        transferSubsystem.stopTransferMotor();
    }

    @Override
    public boolean isFinished() {
        return (timer.seconds() > SHOOTING_DURATION);
    }
}
