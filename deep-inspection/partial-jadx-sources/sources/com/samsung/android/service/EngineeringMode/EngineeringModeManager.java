package com.samsung.android.service.EngineeringMode;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public final class EngineeringModeManager {
    public static final int ALLOWED = 1;
    public static final int DEV_OK = -16777064;
    public static final int DISABLE = 1;
    public static final int ENABLE = 0;
    public static final int ENG_KERNEL = 0;
    public static final byte[] ERRORBYTE_EM_SERVICE = null;
    public static final byte[] ERRORBYTE_NO_PERMISSION = null;
    public static final int ERROR_COUNTER = -268435436;
    public static final int ERROR_EM_SERVICE = -1000;
    public static final int ERROR_INVALID_ESI = -1400;
    public static final int ERROR_NO_PERMISSION = -1300;
    public static final int ERROR_TUC_ZERO = -1500;
    public static final int MODE_CUST_KERNEL = 3;
    public static final int MODE_DEBUG_LOG = 2;
    public static final int MODE_ENG_KERNEL = 0;
    public static final int MODE_KNOX_TEST = 4;
    public static final int MODE_TEST_ENV = 1;
    public static final int MODE_USB_DEBUG = 1;
    public static final int NATIVE_SUCCESS = 0;
    public static final int NOK = 0;
    public static final int NOT_ALLOWED = 0;
    public static final int OK = 1;
    private static final String TAG = "EngineeringModeManager";
    public static final int USB_DEBUG = 1;
    public static final int USB_DEBUG_ALLOWED = 1;
    public static final int USB_DEBUG_NOT_ALLOWED = 0;
    private final Context mContext;
    private final String mPkgName;
    private IEngineeringModeService mService;

    public static class EmPacketManager {
        private static final int EMP_2BYTES = 2;
        private static final int EMP_3BYTES = 3;
        private static final int EMP_4BYTES = 4;
        private static final int EMP_MAGIC_SIZE = 4;
        private static final int EMP_MAX_DEVICE_NUM = 500;
        private static final int EMP_MAX_MODE_DESC = 128;
        private static final int EMP_MAX_MODE_NAME = 32;
        private int headerLen;
        private int mNumOfDevice;
        private int mOTPtime;
        private int mPos;
        private int[] mPosDeviceInfo;
        private int mPosGroupDb;
        private int mPosIntegrityInfo;
        private int mPosIssuerInfo;
        private int mPosModeDb;
        private int mPosModeInfo;
        private int mPosTokenInfo;
        private int mPosValidityInfo;
        private String mPrefix;
        private EngineeringModeToken mToken;
        private String mType;
        private String mVersion;

        public static class EmType {
            public static final int DEVI_DID = 2;
            public static final int DEVI_IMEI = 3;
            public static final int DEVI_MODEL_NAME = 1;
            public static final int GRDB_NO_DUPLICATE = 1;
            public static final int INTE_SERVER_CERT = 2;
            public static final int INTE_SIGNATURE = 1;
            public static final int ISSU_IP = 4098;
            public static final int ISSU_MAC = 4099;
            public static final int ISSU_NONCE = 3;
            public static final int ISSU_OTP = 2;
            public static final int ISSU_SINGLE_ID = 1;
            public static final int ISSU_SYSTEM_ID = 4097;
            public static final int MODB_DEVICE_INFO = 1;
            public static final int MODB_EXCLUSIVE = 5;
            public static final int MODB_HIDDEN = 2;
            public static final int MODB_MTUC = 3;
            public static final int MODB_MTUC_VALUE = 4;
            public static final int MODB_USED_ONCE = 6;
            public static final int TOKE_DEVICE_INFO = 2;
            public static final int TOKE_ID = 1;
            public static final int TOKE_NUM_DEVICES = 3;
            public static final int VALI_EXPIRY_DATE = 2;
            public static final int VALI_ISSUED_DATE = 1;

            public EmType() {
                throw new Error("Unresolved compilation problems: \n\tThe import android.os.ServiceManager cannot be resolved\n\tThe import com.samsung.android.service.EngineeringMode.token.EngineeringModeToken cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved\n\tServiceManager cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tThe method parseToken(int, byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tThe method parseToken(byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
            }
        }

        public EmPacketManager() {
            throw new Error("Unresolved compilation problems: \n\tThe import android.os.ServiceManager cannot be resolved\n\tThe import com.samsung.android.service.EngineeringMode.token.EngineeringModeToken cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved\n\tServiceManager cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tThe method parseToken(int, byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tThe method parseToken(byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private String byteArrayToHex(byte[] bArr) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private byte[] getBytes(byte[] bArr, int i6, int i10) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private int getInt(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private int getShort(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private String getStringFromBytes(byte[] bArr) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private int parseDeviceInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseGroupData(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problems: \n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseGroupDb(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private int parseIntegrityInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseIssuerInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseModeData(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problems: \n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseModeDb(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n");
        }

        private int parseModeInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseOTPtime(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseTokenInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        private int parseValidityInfo(byte[] bArr, int i6) {
            throw new Error("Unresolved compilation problem: \n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        public EngineeringModeToken parseToken(byte[] bArr) {
            throw new Error("Unresolved compilation problems: \n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
        }

        public EngineeringModeToken parseToken(int i6, byte[] bArr) {
            throw new Error("Unresolved compilation problems: \n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
        }
    }

    public EngineeringModeManager(Context context) {
        throw new Error("Unresolved compilation problems: \n\tThe import android.os.ServiceManager cannot be resolved\n\tThe import com.samsung.android.service.EngineeringMode.token.EngineeringModeToken cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved\n\tServiceManager cannot be resolved\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tThe method parseToken(int, byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tThe method parseToken(byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tIEngineeringModeService cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n\tEngineeringModeToken cannot be resolved to a type\n");
    }

    public String getExpiryDate() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] getID() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int getNumOfModes() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] getRequestMsg(String str, String str2, byte[] bArr) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public long getServerTime() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int getStatus(int i6) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int getTUC(int i6) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public EngineeringModeToken getToken(int i6, byte[] bArr) {
        throw new Error("Unresolved compilation problems: \n\tEngineeringModeToken cannot be resolved to a type\n\tThe method parseToken(int, byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n\tIEngineeringModeService cannot be resolved to a type\n\tThe method parseToken(byte[]) from the type EngineeringModeManager.EmPacketManager refers to the missing type EngineeringModeToken\n");
    }

    public int installToken(byte[] bArr) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int installTokenForESS(String str) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public boolean isConnected() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int isTokenInstalled() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] makeITLReq(String str, String str2) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] makeTokenReq(String str, String str2, byte[] bArr, String str3) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] makeTokenReqForESS(String str) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int recoveryITL(byte[] bArr) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int removeToken() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public int sendFuseCmd() {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }

    public byte[] getRequestMsg(String str, String str2, byte[] bArr, int i6) {
        throw new Error("Unresolved compilation problem: \n\tIEngineeringModeService cannot be resolved to a type\n");
    }
}
