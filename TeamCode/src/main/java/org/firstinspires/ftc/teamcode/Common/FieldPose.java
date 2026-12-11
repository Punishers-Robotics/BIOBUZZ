package org.firstinspires.ftc.teamcode.Common;

import com.pedropathing.api.PoseFactory;
import com.pedropathing.math.Pose;

public class FieldPose {
    private static final PoseFactory RED_ALLIANCE_POSES = PoseFactory.radians().mirrorX(70.75);

    MyRobot robot;

    public FieldPose(MyRobot robot){
        this.robot = robot;
    }

    private static final double FIELD_LENGTH = 141.5;
    private static final double FIELD_WIDTH = 141.5;
    public static final PoseFactory BluePoses = PoseFactory.radians();
    public static final PoseFactory RedPoses =
            BluePoses.mirrorX(FIELD_LENGTH / 2.0)
                    .mirrorY(FIELD_WIDTH / 2.0);

    public static final PoseFactory GoalRedPoses =
            BluePoses.mirrorX(FIELD_WIDTH / 2.0);

    // Field poses are defined for Blue and mirrored automatically for Red.
    public Pose getGoalPose(){
        if (robot.followerSubsystem.follower.pose().y() > 70.5){
            return getGoalPoseForAlliance(new Pose(83, 86));
        }
        else {
            return getGoalPoseForAlliance(new Pose(83, 56));
        }
    }
    public static Pose rightShootingPose(){
        return getPoseForAlliance(new Pose(100, 125, Math.toRadians(270)));
    }
    public static Pose leftShootingPose(){
        return getPoseForAlliance(new Pose(81, 16, Math.toRadians(270)));
    }
    public static Pose cornerStart(){
        return getPoseForAlliance(new Pose(130, 9, Math.toRadians(90)));
    }

    public static Pose cornerPark(){
        return getPoseForAlliance(new Pose(130, 32, Math.toRadians(90)));
    }
    public static Pose startLeftWallHiveDownPose(){
        return getPoseForAlliance(new Pose(81, 9, Math.toRadians(90)));
    }
    public static Pose startRightWallHiveUpPose(){
        return getPoseForAlliance(new Pose(81, 132.5, Math.toRadians(270)));
    }
    public static Pose leaveRightWallStart(){
        return getPoseForAlliance(new Pose(81, 120, Math.toRadians(270)));
    }
    public static Pose gardenPickup(){
        return getPoseForAlliance(new Pose(118.5, 125, Math.toRadians(0)));
    }

    public static Pose gardenIntake(){
        return getPoseForAlliance(new Pose(132.5, 128.5, Math.toRadians(0)));
    }

    public static Pose extraPickup(){
        return getPoseForAlliance(new Pose(110, 20, Math.toRadians(270)));
    }

    public static Pose extraIntake(){
        return getPoseForAlliance(new Pose(110, 8, Math.toRadians(270)));
    }

    public static Pose prePark(){
        return getPoseForAlliance(new Pose(110, 45, Math.toRadians(0)));
    }
    public static Pose park(){
        return getPoseForAlliance(new Pose(125, 45, Math.toRadians(0)));
    }
    public static Pose rightFlowerPickupPose(){
        return getPoseForAlliance((new Pose(17.38,46.88,Math.toRadians(180))));
    }
    public static Pose rightFlowerIntake(){
        return getPoseForAlliance((new Pose(7,47,Math.toRadians(180))));
    }
    public static Pose leftFlowerPickupPose(){
        return getPoseForAlliance(new Pose(46.79,127.19, Math.toRadians(90)));
    }
    public static Pose leftFlowerIntake(){
        return getPoseForAlliance(new Pose(47,130, Math.toRadians(90)));
    }

    public static Pose scoreNearGoal() {
        return getPoseForAlliance(new Pose(62, 88.5, Math.toRadians(130)));
    }

    public static Pose scoreFarFromGoal() {
        return getPoseForAlliance(new Pose(55.8, 16.5, Math.toRadians(180)));
    }

    private static Pose getPoseForAlliance(Pose pose){
        PoseFactory poseFactory =
                MatchState.getInstance().getAlliance() == Alliance.Red ? RedPoses : BluePoses;

        return poseFactory.of(pose.x(), pose.y(), pose.heading());
    }

    private static Pose getGoalPoseForAlliance(Pose pose){
        PoseFactory poseFactory =
                MatchState.getInstance().getAlliance() == Alliance.Red ? GoalRedPoses : BluePoses;

        return poseFactory.of(pose.x(), pose.y(), pose.heading());
    }
}
