package com.android.thememanager.basemodule.ai.db;

import android.net.Uri;
import android.text.TextUtils;
import androidx.annotation.o0;
import androidx.annotation.q0;
import androidx.room.j0;
import androidx.room.w;
import androidx.room.z0;
import com.android.thememanager.basemodule.ai.model.AIDetermineModel;
import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.miui.keyguard.editor.utils.j4;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miwallpaper.q;
import com.theme.pet.maml.AiPetProvider;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
@w(tableName = "AIGenerateTable")
public class AIWallpaperBean {

    @j0
    public static final int SOURCE_TYPE_PRESET = 1;

    @j0
    public static final int SOURCE_TYPE_USER = 0;

    @j0
    public int actionCode;

    @androidx.room.j(name = "aes_key", typeAffinity = 2)
    public String aesKey;

    @j0
    public String backgroundPhotoPath;

    @androidx.room.j(name = "biz_id", typeAffinity = 2)
    public String bizId;

    @androidx.room.j(name = "build_rearscreen", typeAffinity = 3)
    public int buildRearScreen;

    @androidx.room.j(name = "cover_pic_path", typeAffinity = 2)
    public String coverPicPath;

    @androidx.room.j(name = "create_time", typeAffinity = 3)
    public long createTime;

    @androidx.room.j(name = "delete_status", typeAffinity = 3)
    public int deleteStatus;

    @j0
    public boolean directHandleTask;

    @j0
    public int dynamic;

    @j0
    public List<AIDetermineModel.StyleBean> dynamicStylizationList;

    @j0
    public int errCode;

    @j0
    public String errMsg;

    @j0
    public String errorTips;

    @androidx.room.j(name = "generated_content_type", typeAffinity = 3)
    public int generatedContentType;

    @j0
    public List<String> groupPhotoFileUrls;

    @j0
    public String groupPhotoPicTypesJson;

    @j0
    public String groupPhotoTemplateId;

    @j0
    public String groupPhotoTemplatePreviewPath;

    @j0
    public Uri intentUri;

    @j0
    public boolean isContinue;

    @o0
    @z0
    @androidx.room.j(name = AiPetProvider.f145503f, typeAffinity = 2)
    public String localIdentify;

    @j0
    public List<String> machineAuditErrorCodes;

    @androidx.room.j(name = "mtz_local_url", typeAffinity = 2)
    public String mtzLocalUrl;

    @androidx.room.j(name = "mtz_url", typeAffinity = 2)
    public String mtzUrl;

    @j0
    public List<String> personPhotoPaths;

    @j0
    public String picNum;

    @j0
    public String picTypes;

    @androidx.room.j(name = "pre_fds_signature_url", typeAffinity = 2)
    public String preFdsSignatureUrl;

    @j0
    public List<String> preFdsSignatureUrls;

    @j0
    public int progress;

    @j0
    public String resourceDescription;

    @j0
    public String resourceName;

    @j0
    public String resourceTitle;

    @j0
    public String selectBgPic;

    @j0
    public boolean shouldWait;

    @androidx.room.j(name = "source_type", typeAffinity = 3)
    public int sourceType;

    @androidx.room.j(name = "state", typeAffinity = 2)
    public String state;

    @androidx.room.j(name = "state_extra_info", typeAffinity = 2)
    public String stateExtraInfo;

    @j0
    public List<AIDetermineModel.StyleBean> staticStylizationList;

    @androidx.room.j(name = "style_id", typeAffinity = 2)
    public String styleId;

    @androidx.room.j(name = "style_pic_down_path", typeAffinity = 2)
    public String stylePicDownloadPath;

    @j0
    public String subScene;

    @j0
    public String subState;

    @androidx.room.j(name = "task_id", typeAffinity = 2)
    public String taskId;

    @androidx.room.j(name = com.android.thememanager.basemodule.analysis.i.f58345n9, typeAffinity = 3)
    public int taskStatus;

    @androidx.room.j(name = "update_time", typeAffinity = 3)
    public long updateTime;

    @androidx.room.j(name = "download_path", typeAffinity = 2)
    public String videoDownloadPath;

    @androidx.room.j(name = "video_info_extra", typeAffinity = 2)
    public String videoInfoExtra;

    @androidx.room.j(name = q.L0, typeAffinity = 2)
    public String videoPath;

    @androidx.room.j(name = "preview_Path", typeAffinity = 2)
    public String videoPreviewPath;

    @j0
    private Gson gson = null;

    @j0
    public Boolean isNewTask = Boolean.FALSE;

    public AIWallpaperBean(@o0 String localIdentify) {
        this.localIdentify = localIdentify;
    }

    private Gson getGson() {
        MethodRecorder.i(4557);
        if (this.gson == null) {
            this.gson = new Gson();
        }
        Gson gson = this.gson;
        MethodRecorder.o(4557);
        return gson;
    }

    private int getIntFromJsonObj(JsonObject jsonObject, String key) {
        MethodRecorder.i(4571);
        if (jsonObject == null) {
            MethodRecorder.o(4571);
            return 0;
        }
        JsonElement jsonElement = jsonObject.get(key);
        if (jsonElement == null) {
            MethodRecorder.o(4571);
            return 0;
        }
        int asInt = jsonElement.getAsInt();
        MethodRecorder.o(4571);
        return asInt;
    }

    private String getStringFromJsonObj(JsonObject jsonObject, String key) {
        MethodRecorder.i(4570);
        if (jsonObject == null) {
            MethodRecorder.o(4570);
            return null;
        }
        JsonElement jsonElement = jsonObject.get(key);
        if (jsonElement == null) {
            MethodRecorder.o(4570);
            return null;
        }
        String asString = jsonElement.getAsString();
        MethodRecorder.o(4570);
        return asString;
    }

    public AIWallpaperBean copy() {
        MethodRecorder.i(4560);
        AIWallpaperBean aIWallpaperBean = new AIWallpaperBean();
        aIWallpaperBean.localIdentify = this.localIdentify;
        aIWallpaperBean.bizId = this.bizId;
        aIWallpaperBean.coverPicPath = this.coverPicPath;
        aIWallpaperBean.taskId = this.taskId;
        aIWallpaperBean.aesKey = this.aesKey;
        aIWallpaperBean.state = this.state;
        aIWallpaperBean.stateExtraInfo = this.stateExtraInfo;
        aIWallpaperBean.progress = this.progress;
        aIWallpaperBean.subState = this.subState;
        aIWallpaperBean.errCode = this.errCode;
        aIWallpaperBean.errMsg = this.errMsg;
        aIWallpaperBean.sourceType = this.sourceType;
        aIWallpaperBean.videoPath = this.videoPath;
        aIWallpaperBean.videoPreviewPath = this.videoPreviewPath;
        aIWallpaperBean.videoDownloadPath = this.videoDownloadPath;
        aIWallpaperBean.createTime = this.createTime;
        aIWallpaperBean.updateTime = this.updateTime;
        aIWallpaperBean.preFdsSignatureUrl = this.preFdsSignatureUrl;
        aIWallpaperBean.preFdsSignatureUrls = this.preFdsSignatureUrls;
        aIWallpaperBean.deleteStatus = this.deleteStatus;
        aIWallpaperBean.videoInfoExtra = this.videoInfoExtra;
        aIWallpaperBean.taskStatus = this.taskStatus;
        aIWallpaperBean.buildRearScreen = this.buildRearScreen;
        aIWallpaperBean.mtzUrl = this.mtzUrl;
        aIWallpaperBean.mtzLocalUrl = this.mtzLocalUrl;
        aIWallpaperBean.generatedContentType = this.generatedContentType;
        aIWallpaperBean.styleId = this.styleId;
        aIWallpaperBean.stylePicDownloadPath = this.stylePicDownloadPath;
        aIWallpaperBean.personPhotoPaths = this.personPhotoPaths;
        aIWallpaperBean.dynamic = this.dynamic;
        aIWallpaperBean.backgroundPhotoPath = this.backgroundPhotoPath;
        aIWallpaperBean.groupPhotoTemplateId = this.groupPhotoTemplateId;
        aIWallpaperBean.groupPhotoFileUrls = this.groupPhotoFileUrls;
        aIWallpaperBean.groupPhotoPicTypesJson = this.groupPhotoPicTypesJson;
        aIWallpaperBean.groupPhotoTemplatePreviewPath = this.groupPhotoTemplatePreviewPath;
        aIWallpaperBean.picNum = this.picNum;
        aIWallpaperBean.selectBgPic = this.selectBgPic;
        aIWallpaperBean.picTypes = this.picTypes;
        MethodRecorder.o(4560);
        return aIWallpaperBean;
    }

    public AIWallpaperBean copyToDisk() {
        MethodRecorder.i(4558);
        if (TextUtils.isEmpty(this.state)) {
            AIWallpaperBean aIWallpaperBeanCopy = copy();
            MethodRecorder.o(4558);
            return aIWallpaperBeanCopy;
        }
        String str = this.state;
        str.getClass();
        if (str.equals("Error")) {
            JsonObject jsonObject = new JsonObject();
            jsonObject.addProperty("PARAM_ERROR_CODE", Integer.valueOf(this.errCode));
            jsonObject.addProperty("PARAM_ERROR_MSG", this.errMsg);
            jsonObject.addProperty("PARAM_SUB_SCENE", this.subScene);
            jsonObject.addProperty("PARAM_DYNAMIC", Integer.valueOf(this.dynamic));
            this.stateExtraInfo = getGson().toJson((JsonElement) jsonObject);
        } else if (str.equals(com.android.thememanager.basemodule.ai.state.a.f58111d)) {
            JsonObject jsonObject2 = new JsonObject();
            jsonObject2.addProperty("PARAM_SUB_STATE", this.subState);
            jsonObject2.addProperty("PARAM_SUB_PROGRESS", Integer.valueOf(this.progress));
            jsonObject2.addProperty("PARAM_SUB_SCENE", this.subScene);
            jsonObject2.addProperty("PARAM_DYNAMIC", Integer.valueOf(this.dynamic));
            this.stateExtraInfo = getGson().toJson((JsonElement) jsonObject2);
        }
        AIWallpaperBean aIWallpaperBeanCopy2 = copy();
        MethodRecorder.o(4558);
        return aIWallpaperBeanCopy2;
    }

    public boolean equals(@q0 Object obj) {
        MethodRecorder.i(4562);
        boolean z10 = false;
        if (obj == null) {
            MethodRecorder.o(4562);
            return false;
        }
        if (obj == this) {
            MethodRecorder.o(4562);
            return true;
        }
        if (!(obj instanceof AIWallpaperBean)) {
            MethodRecorder.o(4562);
            return false;
        }
        AIWallpaperBean aIWallpaperBean = (AIWallpaperBean) obj;
        if (TextUtils.equals(this.localIdentify, aIWallpaperBean.localIdentify) && TextUtils.equals(this.bizId, aIWallpaperBean.bizId) && TextUtils.equals(this.coverPicPath, aIWallpaperBean.coverPicPath) && TextUtils.equals(this.taskId, aIWallpaperBean.taskId) && TextUtils.equals(this.aesKey, aIWallpaperBean.aesKey) && TextUtils.equals(this.state, aIWallpaperBean.state) && TextUtils.equals(this.stateExtraInfo, aIWallpaperBean.stateExtraInfo) && this.createTime == aIWallpaperBean.createTime && this.updateTime == aIWallpaperBean.updateTime && this.progress == aIWallpaperBean.progress && this.sourceType == aIWallpaperBean.sourceType && TextUtils.equals(this.videoPath, aIWallpaperBean.videoPath) && TextUtils.equals(this.subState, aIWallpaperBean.subState) && this.errCode == aIWallpaperBean.errCode && TextUtils.equals(this.errMsg, aIWallpaperBean.errMsg) && TextUtils.equals(this.errorTips, aIWallpaperBean.errorTips) && this.deleteStatus == aIWallpaperBean.deleteStatus && TextUtils.equals(this.videoInfoExtra, aIWallpaperBean.videoInfoExtra) && TextUtils.equals(this.preFdsSignatureUrl, aIWallpaperBean.preFdsSignatureUrl) && this.taskStatus == aIWallpaperBean.taskStatus && this.buildRearScreen == aIWallpaperBean.buildRearScreen && TextUtils.equals(this.mtzUrl, aIWallpaperBean.mtzUrl) && TextUtils.equals(this.mtzLocalUrl, aIWallpaperBean.mtzLocalUrl) && this.generatedContentType == aIWallpaperBean.generatedContentType) {
            z10 = true;
        }
        MethodRecorder.o(4562);
        return z10;
    }

    public int hashCode() {
        MethodRecorder.i(4561);
        int iHashCode = Objects.hashCode(this.localIdentify) + Objects.hashCode(this.bizId) + Objects.hashCode(this.coverPicPath) + Objects.hashCode(this.taskId) + Objects.hashCode(this.aesKey) + Objects.hashCode(this.state) + Objects.hashCode(this.stateExtraInfo) + Long.valueOf(this.createTime).hashCode() + Integer.valueOf(this.sourceType).hashCode() + Objects.hashCode(this.videoPath) + this.progress + Objects.hashCode(this.subState) + this.errCode + Objects.hashCode(this.errMsg) + Objects.hashCode(this.errorTips) + Integer.valueOf(this.deleteStatus).hashCode() + Objects.hashCode(this.videoInfoExtra) + Objects.hashCode(this.preFdsSignatureUrl) + Long.valueOf(this.updateTime).hashCode() + Integer.valueOf(this.taskStatus).hashCode() + this.buildRearScreen + Objects.hashCode(this.mtzUrl) + Objects.hashCode(this.mtzLocalUrl) + this.generatedContentType;
        MethodRecorder.o(4561);
        return iHashCode;
    }

    public boolean isBuildRearScreen() {
        MethodRecorder.i(4565);
        boolean z10 = this.buildRearScreen == 1;
        MethodRecorder.o(4565);
        return z10;
    }

    public boolean isGenerateSubState() {
        MethodRecorder.i(4564);
        boolean z10 = TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58140e) || TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58142g) || TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58141f) || TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58143h);
        MethodRecorder.o(4564);
        return z10;
    }

    public boolean isImage() {
        MethodRecorder.i(4566);
        boolean z10 = this.generatedContentType == 2;
        MethodRecorder.o(4566);
        return z10;
    }

    public boolean isMtz() {
        MethodRecorder.i(4568);
        boolean z10 = this.generatedContentType == 5;
        MethodRecorder.o(4568);
        return z10;
    }

    public boolean isPullSubState() {
        MethodRecorder.i(4563);
        boolean z10 = TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58142g) || TextUtils.equals(this.subState, com.android.thememanager.basemodule.ai.state.c.f58141f);
        MethodRecorder.o(4563);
        return z10;
    }

    public boolean isVideo() {
        MethodRecorder.i(4567);
        boolean z10 = this.generatedContentType == 3;
        MethodRecorder.o(4567);
        return z10;
    }

    public void readFromDisk() {
        MethodRecorder.i(4559);
        String str = this.state;
        if (str == null) {
            MethodRecorder.o(4559);
            return;
        }
        str.getClass();
        switch (str) {
            case "Complete":
                if (this.stateExtraInfo != null) {
                    JsonObject jsonObject = (JsonObject) getGson().fromJson(this.stateExtraInfo, JsonObject.class);
                    this.subScene = getStringFromJsonObj(jsonObject, "PARAM_SUB_SCENE");
                    this.dynamic = getIntFromJsonObj(jsonObject, "PARAM_DYNAMIC");
                    break;
                } else {
                    MethodRecorder.o(4559);
                    return;
                }
                break;
            case "Error":
                if (this.stateExtraInfo != null) {
                    JsonObject jsonObject2 = (JsonObject) getGson().fromJson(this.stateExtraInfo, JsonObject.class);
                    this.errCode = getIntFromJsonObj(jsonObject2, "PARAM_ERROR_CODE");
                    this.errMsg = getStringFromJsonObj(jsonObject2, "PARAM_ERROR_MSG");
                    this.subScene = getStringFromJsonObj(jsonObject2, "PARAM_SUB_SCENE");
                    this.dynamic = getIntFromJsonObj(jsonObject2, "PARAM_DYNAMIC");
                    break;
                } else {
                    MethodRecorder.o(4559);
                    return;
                }
                break;
            case "Generate":
                if (this.stateExtraInfo != null) {
                    JsonObject jsonObject3 = (JsonObject) getGson().fromJson(this.stateExtraInfo, JsonObject.class);
                    this.progress = getIntFromJsonObj(jsonObject3, "PARAM_SUB_PROGRESS");
                    this.subState = getStringFromJsonObj(jsonObject3, "PARAM_SUB_STATE");
                    this.subScene = getStringFromJsonObj(jsonObject3, "PARAM_SUB_SCENE");
                    this.dynamic = getIntFromJsonObj(jsonObject3, "PARAM_DYNAMIC");
                    break;
                } else {
                    MethodRecorder.o(4559);
                    return;
                }
                break;
        }
        MethodRecorder.o(4559);
    }

    public void restoreGroupPhotoMetadata() {
        MethodRecorder.i(4569);
        if (TextUtils.isEmpty(this.videoInfoExtra)) {
            MethodRecorder.o(4569);
            return;
        }
        try {
            JsonObject jsonObject = (JsonObject) getGson().fromJson(this.videoInfoExtra, JsonObject.class);
            if (jsonObject == null) {
                MethodRecorder.o(4569);
                return;
            }
            this.groupPhotoTemplateId = getStringFromJsonObj(jsonObject, j4.f129906h);
            if (jsonObject.has("isDynamic")) {
                this.dynamic = jsonObject.get("isDynamic").getAsBoolean() ? 1 : 0;
            }
            if (jsonObject.has("personPhotoPaths") && jsonObject.get("personPhotoPaths").isJsonArray()) {
                this.personPhotoPaths = new ArrayList();
                Iterator<JsonElement> it = jsonObject.getAsJsonArray("personPhotoPaths").iterator();
                while (it.hasNext()) {
                    this.personPhotoPaths.add(it.next().getAsString());
                }
            }
            this.backgroundPhotoPath = getStringFromJsonObj(jsonObject, "backgroundPhotoPath");
            this.groupPhotoPicTypesJson = getStringFromJsonObj(jsonObject, "picTypesJson");
        } catch (Exception unused) {
        }
        MethodRecorder.o(4569);
    }

    @o0
    public String toString() {
        MethodRecorder.i(4572);
        String str = "AIWallpaperBean{localIdentify='" + this.localIdentify + "', bizId='" + this.bizId + "', coverPicPath='" + this.coverPicPath + "', videoPath='" + this.videoPath + "', taskId='" + this.taskId + "', aesKey='" + this.aesKey + "', state='" + this.state + "', stateExtraInfo='" + this.stateExtraInfo + "', createTime=" + this.createTime + ", updateTime=" + this.updateTime + ", sourceType=" + this.sourceType + ", progress=" + this.progress + ", subState='" + this.subState + "', errCode=" + this.errCode + ", errMsg='" + this.errMsg + "', errorTips='" + this.errorTips + "', preFdsSignatureUrl='" + this.preFdsSignatureUrl + "', shouldWait=" + this.shouldWait + ", intentUri=" + this.intentUri + ", deleteStatus=" + this.deleteStatus + ", videoInfoExtra=" + this.videoInfoExtra + '}';
        MethodRecorder.o(4572);
        return str;
    }

    private AIWallpaperBean() {
    }
}
