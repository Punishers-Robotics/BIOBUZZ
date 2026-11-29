package org.firstinspires.ftc.teamcode.Common;

import com.pedropathing.algorithm.Foresight;
import com.pedropathing.algorithm.ForesightConfig;
import com.pedropathing.controllers.Controller;
import com.pedropathing.follower.Follower;
import com.pedropathing.math.Matrix;
import com.pedropathing.math.Vector2D;
import com.pedropathing.revhub.drivetrains.Mecanum;
import com.pedropathing.revhub.drivetrains.MecanumConfig;
import com.pedropathing.revhub.localizers.PinpointConfig;
import com.pedropathing.revhub.localizers.PinpointLocalizer;
import com.qualcomm.hardware.gobilda.GoBildaPinpointDriver;
import com.qualcomm.robotcore.hardware.DcMotorSimple;
import com.qualcomm.robotcore.hardware.HardwareMap;

public class PedroPathingConstants {
    public static final MecanumConfig driveConstants = new MecanumConfig(c -> {
        c.frontLeftName.set("frontLeft");
        c.frontRightName.set("frontRight");
        c.backLeftName.set("rearLeft");
        c.backRightName.set("rearRight");
        c.frontLeftDirection.set(DcMotorSimple.Direction.REVERSE);
        c.backLeftDirection.set(DcMotorSimple.Direction.REVERSE);
        c.frontRightDirection.set(DcMotorSimple.Direction.FORWARD);
        c.backRightDirection.set(DcMotorSimple.Direction.FORWARD);
        c.manualBrakeMode.set(true);
    });

    public static final PinpointConfig localizerConstants = new PinpointConfig(c -> {
        c.name.set("pinpoint");
        c.xPodOffset.set(7.0);
        c.yPodOffset.set(-4.5);
        c.xPodDirection.set(GoBildaPinpointDriver.EncoderDirection.FORWARD);
        c.yPodDirection.set(GoBildaPinpointDriver.EncoderDirection.REVERSED);
        c.podType.set(GoBildaPinpointDriver.GoBildaOdometryPods.goBILDA_4_BAR_POD);
    });

    // Pedro 3 replaces the old PID configuration; these example coefficients must be re-tuned on the robot.
    public static ForesightConfig foresightConstants = new ForesightConfig(
            c -> {
                Controller primaryTranslationalForward = Controller.proportional(0.414412317214908);
                Controller secondaryTranslationalForward = Controller.proportional(0.15311427790985263);
                Controller primaryTranslationalLateral = Controller.proportional(1.1464547340836517);
                Controller secondaryTranslationalLateral = Controller.proportional(0.42358439040922313);

                c.forwardTranslational.set(Controller.piecewise(secondaryTranslationalForward).put(2.5, primaryTranslationalForward));
                c.strafeTranslational.set(Controller.piecewise(secondaryTranslationalLateral).put(2.5, primaryTranslationalLateral));

                c.coast.set(Controller.proportionalFeedforward(0.012324333702794756));
                c.brake.set(Controller.proportionalFeedforward(0.010475683647375543));

                c.headingFeedback.set(Controller.proportional(6.118328273149492));
                c.headingBrakeCoefficients.set(Vector2D.cartesian(0.05846938581990891, 0.007643414320803228));

                c.linearBrakeCoefficients.set(Matrix.diag(0.1781635175923211, 0.10534080166029844));
                c.quadraticBrakeCoefficients.set(Matrix.diag(1.0890091683173966E-4, 0.0011914083300111331));

                c.maxAchievableForwardVelocity.set(82.34702894302481);
                c.maxAchievableStrafeVelocity.set(65.21528789433107);
                c.naturalForwardDeceleration.set(38.917758784143565);
                c.naturalStrafeDeceleration.set(63.43906061822087);
            }
    );
    public static Follower createFollower(HardwareMap hardwareMap) {
        return new Follower(
                new PinpointLocalizer(hardwareMap, localizerConstants),
                new Mecanum(hardwareMap, driveConstants),
                new Foresight(foresightConstants)
        );
    }
}
