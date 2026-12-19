package com.samsung.android.lib.episode;

import android.os.Build;
import android.os.SemSystemProperties;
import android.util.Base64;
import android.util.Log;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class EpisodeUtils {
    private static final String TAG = "Eternal/EpisodeUtils";

    public static String compressString(String str) {
        if (str != null && str.length() != 0) {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                    try {
                        gZIPOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                        gZIPOutputStream.flush();
                        gZIPOutputStream.finish();
                        String str2 = new String(Base64.encode(byteArrayOutputStream.toByteArray(), 2), StandardCharsets.UTF_8);
                        gZIPOutputStream.close();
                        byteArrayOutputStream.close();
                        return str2;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            try {
                                gZIPOutputStream.close();
                            } catch (Throwable th4) {
                                th2.addSuppressed(th4);
                            }
                            throw th3;
                        }
                    }
                } catch (Throwable th5) {
                    try {
                        throw th5;
                    } catch (Throwable th6) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (Throwable th7) {
                            th5.addSuppressed(th7);
                        }
                        throw th6;
                    }
                }
            } catch (IOException | IllegalArgumentException e3) {
                e3.printStackTrace();
            }
        }
        return null;
    }

    public static String convertListToString(List<String> list) {
        StringBuilder sb2 = new StringBuilder();
        if (list != null) {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                sb2.append(it.next());
                sb2.append(",");
            }
        }
        return sb2.toString();
    }

    public static ArrayList<String> convertStringToArrayList(String str) {
        if (str == null) {
            return null;
        }
        return new ArrayList<>(Arrays.asList(str.split(",")));
    }

    public static String decompressString(String str) {
        if (str == null) {
            return null;
        }
        byte[] bArrDecode = Base64.decode(str, 2);
        String strTrim = new String(Base64.decode(str, 2), StandardCharsets.UTF_8).trim();
        if (strTrim != null && strTrim.length() > 0 && bArrDecode != null && bArrDecode.length > 0) {
            StringBuilder sb2 = new StringBuilder();
            try {
                GZIPInputStream gZIPInputStream = new GZIPInputStream(new ByteArrayInputStream(bArrDecode));
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(gZIPInputStream, StandardCharsets.UTF_8));
                    while (true) {
                        try {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                bufferedReader.close();
                                gZIPInputStream.close();
                                return sb2.toString();
                            }
                            sb2.append(line);
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                try {
                                    bufferedReader.close();
                                } catch (Throwable th4) {
                                    th2.addSuppressed(th4);
                                }
                                throw th3;
                            }
                        }
                        try {
                            throw th;
                        } catch (Throwable th5) {
                            try {
                                gZIPInputStream.close();
                            } catch (Throwable th6) {
                                th.addSuppressed(th6);
                            }
                            throw th5;
                        }
                    }
                } catch (Throwable th7) {
                    throw th7;
                }
            } catch (IOException | IllegalArgumentException e3) {
                e3.printStackTrace();
            }
        }
        return null;
    }

    public static String getCurrentDeviceType() {
        return SemSystemProperties.get("ro.build.characteristics");
    }

    public static String getDtdVersion() {
        int i6 = Build.VERSION.SDK_INT;
        if (i6 != 33) {
            return i6 != 34 ? EpisodeConstant.V_DTD_VERSION : EpisodeConstant.U_DTD_VERSION;
        }
        return EpisodeConstant.T_DTD_VERSION;
    }

    public static boolean isSettingAppSupportBnR() {
        Log.d(TAG, "isSettingAppSupportBnR() - osVersion : " + Build.VERSION.SDK_INT + " / isEngBinary : " + Build.TYPE.equals("eng"));
        return true;
    }
}
