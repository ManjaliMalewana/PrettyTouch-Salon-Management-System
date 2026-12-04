
package com.janani.prettytouch.constVar;

import java.io.File;
import java.nio.file.Paths;

public class FIleConst {

    // Configurable database directory
    public static final String FILE_PATH = getDataPath();

    private static String getDataPath() {

        String dataPath = System.getenv("PRETTYTOUCH_DATA_PATH");

        if (dataPath == null || dataPath.isBlank()) {
            dataPath = System.getProperty(
                "prettytouch.data.path",
                "dataFile"
            );
        }

        return Paths.get(dataPath)
                .toAbsolutePath()
                .normalize()
                .toString() + File.separator;
    }

    // User database
    public static final String USER_FILE = "users.csv";

    public static final String[] USER_HEADERS = {
        "id", "createdBy", "createdAt", "status",
        "username", "password", "firstName",
        "lastName", "role", "phoneNumber",
        "dob", "email"
    };

    // Service database
    public static final String SERVICE_FILE = "services.csv";

    public static final String[] SERVICE_HEADERS = {
        "id", "createdBy", "createdAt", "status",
        "type", "serviceName", "description",
        "printPrice", "realPrice", "imageUrl", "isOffer"
    };

    // Appointment database
    public static final String APPOINTMENT_FILE = "appointments.csv";

    public static final String[] APPOINTMENT_HEADERS = {
        "id", "createdBy", "createdAt", "status",
        "serviceId", "date", "timeSlotId",
        "requestData", "userId"
    };

    // Payment database
    public static final String PAYMENT_FILE = "payment.csv";

    public static final String[] PAYMENT_HEADERS = {
        "id", "createdBy", "createdAt", "status",
        "appointmentId", "amount", "cash"
    };

    // Customer feedback database
    public static final String RATING_FILE = "rating.csv";

    public static final String[] RATING_HEADERS = {
        "id", "createdBy", "createdAt", "status",
        "rating", "comment", "appointmentId"
    };
}
