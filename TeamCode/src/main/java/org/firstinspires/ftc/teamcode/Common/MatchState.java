package org.firstinspires.ftc.teamcode.Common;

import com.pedropathing.math.Pose;

public class MatchState {

    private static MatchState instance;

    private Alliance selectedAlliance;
    private StartingPosition selectedStartingPosition;
    private Pose startingPose;

    private MatchState() {
        selectedAlliance = Alliance.Blue;
        selectedStartingPosition = StartingPosition.RightWallHiveUp;
    }

    public static MatchState getInstance() {
        if (instance == null) {
            instance = new MatchState();
            instance.updateStartingPose();
        }
        return instance;
    }

    public void initializeForMatchWithGamepad(MyRobot robot) {
        if (robot.gamepad1().dpadLeftWasReleased()) {
            selectedAlliance = Alliance.Blue;
        }
        if (robot.gamepad1().dpadRightWasReleased()) {
            selectedAlliance = Alliance.Red;
        }

//        if (robot.gamepad1().dpadUpWasReleased()) {
//            selectedStartingPosition = StartingPosition.RightWallHiveUp;
//        }
//        if (robot.gamepad1().dpadDownWasReleased()) {
//            selectedStartingPosition = StartingPosition.LeftWallHiveDown;
//        }

        if (robot.gamepad1().dpadUpWasReleased()) {
            StartingPosition[] positions = StartingPosition.values();

            int next = (selectedStartingPosition.ordinal() + 1)
                    % positions.length;

            selectedStartingPosition = positions[next];
        }

        if (robot.gamepad1().dpadDownWasReleased()) {
            selectedStartingPosition =
                    StartingPosition.StartFromCurrentPosition;
        }

        updateStartingPose();
        robot.telemetry().addData("Alliance", selectedAlliance);
        robot.telemetry().addData("Auto start", selectedStartingPosition);
        robot.telemetry().addData("Starting pose", startingPose);
        robot.telemetry().update();
    }

    public Alliance getAlliance() {
        return selectedAlliance;
    }

    public StartingPosition getSelectedStartingPosition() {
        return selectedStartingPosition;
    }

    public Pose getStartingPose() {
        return startingPose;
    }

    public void setStartingPose(Pose startingPose) {
        this.startingPose = startingPose;
    }

    private void updateStartingPose() {
        if (selectedStartingPosition == StartingPosition.RightWallHiveUp)
            startingPose = FieldPose.startRightWallHiveUpPose();
        else if (selectedStartingPosition == StartingPosition.LeftWallHiveDown)
            startingPose = FieldPose.startLeftWallHiveDownPose();
        else if (selectedStartingPosition == StartingPosition.LeftCorner)
            startingPose = FieldPose.cornerStart();

        // Intentionally do nothing for a selected start of StartFromCurrentPosition
        // This is set by the Auto routine via setStartingPose at the end of Auto.
        // The selection just provides the opportunity to opt-out of selecting a
        // fixed start pose during a match, but allows the ability to practice
        // in Teleop without first running Auto.
    }
}
