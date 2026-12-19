package com.samsung.android.lib.episode;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import i4.e;
import java.io.InputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public abstract class EpisodeProvider extends ContentProvider {

    @Deprecated
    public static final String ERROR_TYPE_FEATURE = "FEATURE";

    @Deprecated
    public static final String ERROR_TYPE_INVALID_DATA = "INVALID_DATA";

    @Deprecated
    public static final String ERROR_TYPE_PERMISSION = "PERMISSION";

    @Deprecated
    public static final String ERROR_TYPE_STORAGE_FULL = "STORAGE_FULL";

    @Deprecated
    public static final String ERROR_TYPE_UNKNOWN = "UNKNOWN";

    @Deprecated
    public static final String ERROR_TYPE_UNSUPPORTED_DEVICE_TYPE = "UNSUPPORTED_DEVICE_TYPE";

    @Deprecated
    public static final String EXTRA_ACTION = "ACTION";

    @Deprecated
    public static final String EXTRA_CONVERT_DATA_SET = "convertDataSet";

    @Deprecated
    public static final String EXTRA_CONVERT_ERROR_CODE = "convertErrorCode";

    @Deprecated
    public static final String EXTRA_CONVERT_REQUEST_SIZE = "convertRequestSize";

    @Deprecated
    public static final String EXTRA_CONVERT_RESULT = "convertResult";

    @Deprecated
    public static final String EXTRA_CONVERT_RESULT_SET = "convertDataSet";

    @Deprecated
    public static final String EXTRA_CONVERT_SOURCE = "convertSource";

    @Deprecated
    public static final String EXTRA_CONVERT_TYPE = "convertType";

    @Deprecated
    public static final String EXTRA_EXPORT_SESSION_TIME = "EXPORT_SESSION_TIME";

    @Deprecated
    public static final String EXTRA_FILE_URI = "fileUri";

    @Deprecated
    public static final String EXTRA_SAVE_PATH = "SAVE_PATH";

    @Deprecated
    public static final String EXTRA_SECURITY_LEVEL = "SECURITY_LEVEL";

    @Deprecated
    public static final String EXTRA_SESSION_KEY = "SESSION_KEY";

    @Deprecated
    public static final String EXTRA_SOURCE = "SOURCE";
    private static final String TAG = "Eternal/EpisodeProvider";

    @Deprecated
    public static final String TYPE_SCLOUD = "sCloud";

    @Deprecated
    public static final String TYPE_SMART_SWITCH = "smartSwitch";

    /* JADX INFO: renamed from: com.samsung.android.lib.episode.EpisodeProvider$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType;

        static {
            int[] iArr = new int[SceneResult.ErrorType.values().length];
            $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType = iArr;
            try {
                iArr[SceneResult.ErrorType.INVALID_DATA.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[SceneResult.ErrorType.STORAGE_FULL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[SceneResult.ErrorType.UNKNOWN_ERROR.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[SceneResult.ErrorType.NOT_SUPPORTED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[SceneResult.ErrorType.NO_PERMISSION.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[SceneResult.ErrorType.DEVICE_TYPE_MISMATCH.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    private float getEpisodeVersion(String str) {
        if (TextUtils.isEmpty(str)) {
            return 0.0f;
        }
        try {
            return Float.valueOf(str).floatValue();
        } catch (NumberFormatException unused) {
            return 0.0f;
        }
    }

    private List<Scene> getErrorSceneList(List<SceneResult> list) {
        ArrayList arrayList = new ArrayList();
        for (SceneResult sceneResult : list) {
            if (sceneResult.hasError()) {
                Scene.Builder builder = new Scene.Builder(sceneResult.getKey());
                builder.addAttribute(EternalContract.EXTRA_RESTORE_ERROR_TYPE, migrationErrorType(sceneResult.getErrorType()));
                arrayList.add(builder.build());
            }
        }
        return arrayList;
    }

    private Cursor getLoggingData() {
        return null;
    }

    private String getMappingTableData() {
        try {
            InputStream inputStreamOpenRawResource = getContext().getResources().openRawResource(R.raw.action_key_map);
            try {
                String uid = getUID();
                int iAvailable = inputStreamOpenRawResource.available();
                if (iAvailable < 1) {
                    Log.e(TAG, "getMappingTable() - inputStream is empty");
                    inputStreamOpenRawResource.close();
                    return null;
                }
                byte[] bArr = new byte[iAvailable];
                inputStreamOpenRawResource.read(bArr);
                JSONObject jSONObject = new JSONObject(new String(bArr)).getJSONObject(uid);
                if (jSONObject != null) {
                    String string = jSONObject.toString();
                    inputStreamOpenRawResource.close();
                    return string;
                }
                Log.e(TAG, "[" + uid + "] getMappingTableData() uidKeyMap is null");
                inputStreamOpenRawResource.close();
                return null;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    if (inputStreamOpenRawResource != null) {
                        try {
                            inputStreamOpenRawResource.close();
                        } catch (Throwable th4) {
                            th2.addSuppressed(th4);
                        }
                    }
                    throw th3;
                }
            }
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        }
    }

    private List<Scene> getSceneListFromBundle(Bundle bundle) {
        ArrayList arrayList = new ArrayList();
        for (String str : bundle.keySet()) {
            Scene.Builder builder = new Scene.Builder(str);
            builder.setBundle(bundle.getBundle(str));
            arrayList.add(builder.build());
        }
        return arrayList;
    }

    private SourceInfo getSourceInfoFromBundle(Bundle bundle) {
        Bundle bundle2 = bundle.getBundle("version");
        String string = bundle2 != null ? bundle2.getString("version") : null;
        Bundle bundle3 = bundle.getBundle(EternalContract.EXTRA_DEVICE_TYPE);
        String string2 = bundle3 != null ? bundle3.getString("value") : null;
        bundle.remove("version");
        bundle.remove(EternalContract.EXTRA_DEVICE_TYPE);
        return new SourceInfo(string2, string, "");
    }

    private String migrationErrorType(SceneResult.ErrorType errorType) {
        switch (AnonymousClass1.$SwitchMap$com$samsung$android$lib$episode$SceneResult$ErrorType[errorType.ordinal()]) {
            case 1:
                return "INVALID_DATA";
            case 2:
                return "STORAGE_FULL";
            case 3:
                return "UNKNOWN";
            case 4:
                return "FEATURE";
            case 5:
                return "PERMISSION";
            case 6:
                return "UNSUPPORTED_DEVICE_TYPE";
            default:
                return "";
        }
    }

    /* JADX WARN: Code duplicated, block: B:185:0x03e0  */
    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        Bundle bundle2;
        Bundle bundle3;
        Bundle bundle4;
        Bundle bundle5;
        List<String> keySet;
        Bundle bundle6;
        List<Scene> parcelableArrayList;
        SourceInfo sourceInfo;
        String uid = getUID();
        if (str == null) {
            Log.e(TAG, "[" + uid + "] method is null");
            return null;
        }
        if (!verifyCallingPackage(str)) {
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        boolean z2 = getEpisodeVersion(str2) < 2.0f;
        switch (str) {
            case "get_entries":
                bundle2 = new Bundle();
                HashMap<Object, Object> entries = getEntries(bundle.getString(EternalContract.EXTRA_KEY_LIST));
                if (entries != null) {
                    bundle2.putSerializable(EternalContract.EXTRA_ENTRIES, entries);
                }
                bundle5 = bundle2;
                break;
            case "validate":
                if (bundle != null) {
                    try {
                        bundle.setClassLoader(Scene.class.getClassLoader());
                        ArrayList parcelableArrayList2 = bundle.getParcelableArrayList(EternalContract.EXTRA_SCENE_LIST);
                        if (parcelableArrayList2 != null || parcelableArrayList2.size() >= 2) {
                            bundle2 = new Bundle();
                            try {
                                bundle2.putBoolean("value", isValid((Scene) parcelableArrayList2.get(0), (Scene) parcelableArrayList2.get(1)));
                                bundle5 = bundle2;
                            } catch (Exception e3) {
                                e = e3;
                                bundle3 = bundle2;
                                e.printStackTrace();
                                bundle5 = bundle3;
                            }
                        }
                    } catch (Exception e10) {
                        e = e10;
                        bundle3 = null;
                    }
                    break;
                } else {
                    Log.e(TAG, "[" + uid + "]" + str + " extra is empty");
                }
                bundle5 = null;
                break;
            case "is_supported":
                bundle4 = new Bundle();
                String string = bundle.getString(EternalContract.EXTRA_KEY_LIST);
                SceneResult.Builder builder = new SceneResult.Builder(string);
                if (isSupported(string)) {
                    builder.setResult(SceneResult.ResultType.RESULT_OK);
                } else {
                    builder.setResult(SceneResult.ResultType.RESULT_FAIL).setErrorType(SceneResult.ErrorType.NOT_SUPPORTED);
                }
                bundle4.putParcelable(EternalContract.EXTRA_SCENE_RESULT, builder.build());
                bundle5 = bundle4;
                break;
            case "is_openable":
                bundle4 = new Bundle();
                bundle4.putParcelable(EternalContract.EXTRA_SCENE_RESULT, isOpenable(bundle.getString(EternalContract.EXTRA_KEY_LIST)));
                bundle5 = bundle4;
                break;
            case "get_mapping_table":
                bundle5 = new Bundle();
                String mappingTableData = getMappingTableData();
                if (!TextUtils.isEmpty(mappingTableData)) {
                    bundle5.putString(EternalContract.EXTRA_KEY_LIST, mappingTableData);
                    break;
                } else {
                    Log.e(TAG, "[" + uid + "]" + str + " mappingTableData is empty");
                    break;
                }
                break;
            case "get_value_all":
            case "get_value":
                SourceInfo sourceInfo2 = new SourceInfo(bundle);
                if (bundle != null && !bundle.isEmpty()) {
                    if (z2) {
                        keySet = new ArrayList<>(bundle.keySet());
                    } else {
                        try {
                            keySet = (List) bundle.getSerializable(EternalContract.EXTRA_KEY_LIST);
                        } catch (Exception e11) {
                            e11.printStackTrace();
                            keySet = null;
                        }
                    }
                    break;
                } else {
                    Log.e(TAG, "[" + uid + "] extra is empty");
                    keySet = getKeySet();
                }
                StringBuilder sbM = e.m("[", uid, "]", str, " keyList size = ");
                sbM.append(keySet == null ? 0 : keySet.size());
                Log.d(TAG, sbM.toString());
                List<Scene> values = getValues(keySet, sourceInfo2);
                StringBuilder sbM2 = e.m("[", uid, "]", str, " count = ");
                sbM2.append(values == null ? 0 : values.size());
                Log.d(TAG, sbM2.toString());
                if (values != null && !values.isEmpty()) {
                    bundle6 = new Bundle();
                    if (z2) {
                        for (Scene scene : values) {
                            bundle6.putBundle(scene.getKey(), scene.getBundle());
                        }
                    } else {
                        bundle6.putParcelableArrayList(EternalContract.EXTRA_SCENE_LIST, (ArrayList) values);
                        bundle6.putString("version", getVersion());
                        bundle6.putString("dtd_version", EpisodeConstant.DTD_VERSION);
                    }
                    bundle5 = bundle6;
                    break;
                } else {
                    bundle5 = null;
                    break;
                }
                break;
            case "get_uid":
                bundle5 = new Bundle();
                bundle5.putString(EternalContract.EXTRA_UID, uid);
                break;
            case "open":
                open(bundle.getString(EternalContract.EXTRA_KEY_LIST));
                bundle5 = null;
                break;
            case "get_version":
                bundle5 = new Bundle();
                bundle5.putString("version", getVersion());
                break;
            case "set_value_all":
            case "set_value":
                if (bundle == null) {
                    Log.e(TAG, "[" + uid + "]" + str + " extra is null");
                } else {
                    try {
                        if (z2) {
                            sourceInfo = getSourceInfoFromBundle(bundle);
                            parcelableArrayList = getSceneListFromBundle(bundle);
                        } else {
                            bundle.setClassLoader(Scene.class.getClassLoader());
                            parcelableArrayList = bundle.getParcelableArrayList(EternalContract.EXTRA_SCENE_LIST);
                            sourceInfo = new SourceInfo(bundle);
                        }
                        List<SceneResult> values2 = setValues(sourceInfo, parcelableArrayList);
                        StringBuilder sb2 = new StringBuilder("[");
                        sb2.append(uid);
                        sb2.append("]");
                        sb2.append(str);
                        sb2.append(" count = ");
                        sb2.append(parcelableArrayList == null ? 0 : parcelableArrayList.size());
                        sb2.append(" / result count = ");
                        sb2.append(values2 == null ? 0 : values2.size());
                        Log.d(TAG, sb2.toString());
                        if (values2 != null && !values2.isEmpty()) {
                            bundle6 = new Bundle();
                            try {
                                if (z2) {
                                    for (Scene scene2 : getErrorSceneList(values2)) {
                                        bundle6.putBundle(scene2.getKey(), scene2.getBundle());
                                    }
                                } else {
                                    bundle6.putParcelableArrayList(EternalContract.EXTRA_SCENE_RESULT, (ArrayList) values2);
                                }
                                bundle5 = bundle6;
                            } catch (Exception e12) {
                                e = e12;
                                bundle3 = bundle6;
                                e.printStackTrace();
                                bundle5 = bundle3;
                            }
                            break;
                        }
                    } catch (Exception e13) {
                        e = e13;
                        bundle3 = null;
                    }
                }
                bundle5 = null;
                break;
            case "get_test_value":
                List<Scene> testScenes = getTestScenes(bundle.getString(EternalContract.EXTRA_KEY_LIST));
                if (testScenes != null && !testScenes.isEmpty()) {
                    bundle2 = new Bundle();
                    bundle2.putParcelableArrayList(EternalContract.EXTRA_SCENE_LIST, (ArrayList) testScenes);
                    bundle2.putString("version", getVersion());
                    bundle2.putString("dtd_version", EpisodeConstant.DTD_VERSION);
                    bundle5 = bundle2;
                    break;
                } else {
                    bundle5 = null;
                    break;
                }
                break;
            case "get_label":
                bundle5 = new Bundle();
                if (!z2) {
                    bundle5.putSerializable(EternalContract.EXTRA_KEY_LIST, (Serializable) getKeySet());
                    break;
                } else {
                    bundle5.putSerializable("value", (Serializable) getKeySet());
                    break;
                }
                break;
            case "get_dtd_ver":
                bundle5 = new Bundle();
                bundle5.putString("dtd_version", EpisodeConstant.DTD_VERSION);
                break;
            default:
                Log.e(TAG, "Unsupported method called : ".concat(str));
                bundle5 = null;
                break;
        }
        StringBuilder sbM3 = e.m("[", uid, "]", str, " took time : ");
        sbM3.append(System.currentTimeMillis() - jCurrentTimeMillis);
        Log.d(TAG, sbM3.toString());
        return bundle5;
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    public HashMap<Object, Object> getEntries(String str) {
        return null;
    }

    public abstract List<String> getKeySet();

    public List<Scene> getTestScenes(String str) {
        return null;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return null;
    }

    public abstract String getUID();

    public abstract List<Scene> getValues(List<String> list);

    public List<Scene> getValues(List<String> list, SourceInfo sourceInfo) {
        return getValues(list);
    }

    public abstract String getVersion();

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    public SceneResult isOpenable(String str) {
        return null;
    }

    public boolean isSupported(String str) {
        return true;
    }

    public abstract boolean isValid(Scene scene, Scene scene2);

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    public void open(String str) {
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    public abstract List<SceneResult> setValues(SourceInfo sourceInfo, List<Scene> list);

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }

    public boolean verifyCallingPackage(String str) {
        String callingPackage = getCallingPackage();
        if (!TextUtils.isEmpty(callingPackage)) {
            for (String str2 : EternalContract.WELL_KNOWN_CALLING_PACKAGES) {
                if (callingPackage.equalsIgnoreCase(str2)) {
                    return true;
                }
            }
            Log.i(TAG, "[" + callingPackage + "]" + str + " rejected");
        }
        return false;
    }
}
