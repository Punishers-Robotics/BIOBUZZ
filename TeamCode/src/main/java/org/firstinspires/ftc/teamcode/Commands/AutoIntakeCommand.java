package org.firstinspires.ftc.teamcode.Commands;

import com.seattlesolvers.solverslib.command.CommandBase;

import org.firstinspires.ftc.teamcode.Common.MyRobot;

public class AutoIntakeCommand extends CommandBase {
    private final MyRobot robot;

    public AutoIntakeCommand(MyRobot robot) {
        this.robot = robot;
        addRequirements(robot.intakeSubsystem);
    }

    @Override
    public void execute() {
//        if (robot.isShooting) {
//            robot.intakeSubsystem.startIntakeMotorForShooting();
//        } else if (!robot.isTransferFull) {
//            robot.intakeSubsystem.startIntakeMotorForShooting();
//        } else {
//            robot.intakeSubsystem.stopIntakeMotor();
//        }
        robot.intakeSubsystem.startIntakeMotorForShooting();
    }

    @Override
    public void end(boolean interrupted) {
        robot.intakeSubsystem.stopIntakeMotor();
    }
}
