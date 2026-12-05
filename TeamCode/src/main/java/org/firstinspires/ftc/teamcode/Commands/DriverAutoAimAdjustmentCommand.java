package org.firstinspires.ftc.teamcode.Commands;

import com.seattlesolvers.solverslib.command.CommandBase;

import org.firstinspires.ftc.teamcode.Common.MyRobot;

public class DriverAutoAimAdjustmentCommand extends CommandBase {
    MyRobot robot;
    boolean shouldIncrease;
    double adjustmentIncrement = Math.toRadians(2);
    public DriverAutoAimAdjustmentCommand(MyRobot robot, boolean shouldIncrease){
        this.robot = robot;
        this.shouldIncrease = shouldIncrease;
    }

    @Override
    public void execute() {
        double newAdjustmentValue;
        if (shouldIncrease){
            newAdjustmentValue = robot.getDriverAimAdjustment() - adjustmentIncrement;
        }
        else{
            newAdjustmentValue = robot.getDriverAimAdjustment() + adjustmentIncrement;
        }

        robot.setDriverAimAdjustment(newAdjustmentValue);
    }

    @Override
    public boolean isFinished() {
        return true;
    }
}
