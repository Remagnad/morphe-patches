package com.android.thememanager.basemodule.resource.model;

import android.text.TextUtils;
import android.util.Pair;
import androidx.annotation.q0;
import com.android.thememanager.basemodule.resource.constants.c;
import com.android.thememanager.basemodule.resource.constants.f;
import com.android.thememanager.basemodule.utils.o2;
import com.android.thememanager.basemodule.utils.w2;
import com.google.gson.annotations.SerializedName;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public class Resource implements Serializable, Cloneable {
    public static final String CLASSIC_FONT_ID = "10";
    public static final String CLASSIC_LAUNCH_ID = "12";
    public static final String CLASSIC_LOCK_STYLE_ID = "8";
    public static final String CLASSIC_THEME_LOCAL_ID = "0";
    public static final String DEFAULT_ID = "0";
    public static final String DEFAULT_RINGTONE_ID = "0";
    public static final String EXTRA_WALLPAPER_ID = "1";
    public static final int STATUS_LOCAL = 1;
    public static final int STATUS_OLD = 4;
    public static final int STATUS_ONLINE = 2;
    public static final String TYPE_FONT = "FONT";
    public static final String TYPE_REARSCREEN = "REARSCREEN";
    public static final String TYPE_RINGTONE = "RINGTONE";
    public static final String TYPE_THEME = "THEME";
    public static final String TYPE_WALLPAPER = "WALLPAPER";
    private static final long serialVersionUID = 6;
    private volatile DepthDefaultSource depthDefaultSource;
    private boolean isSupportFullScreenAod;
    private volatile LinkedResource linkedResource;

    @SerializedName("iv")
    public boolean rewardTheme;
    private ResourceLocalProperties localProperties = new ResourceLocalProperties();
    private ResourceOnlineProperties onlineProperties = new ResourceOnlineProperties();
    private Map<String, String> extraMeta = new HashMap();

    public static Boolean parseIsThirdParties(String input) {
        MethodRecorder.i(3297);
        if (TextUtils.isEmpty(input)) {
            Boolean bool = Boolean.FALSE;
            MethodRecorder.o(3297);
            return bool;
        }
        try {
            Matcher matcher = Pattern.compile("isThirdParties:\\s*(true|false)").matcher(input);
            if (matcher.find()) {
                Boolean boolValueOf = Boolean.valueOf(Boolean.parseBoolean(matcher.group(1)));
                MethodRecorder.o(3297);
                return boolValueOf;
            }
            Boolean bool2 = Boolean.FALSE;
            MethodRecorder.o(3297);
            return bool2;
        } catch (Exception unused) {
            Boolean bool3 = Boolean.FALSE;
            MethodRecorder.o(3297);
            return bool3;
        }
    }

    public void addParentResources(RelatedResource parentResource) {
        MethodRecorder.i(3225);
        this.localProperties.addParentResources(parentResource);
        MethodRecorder.o(3225);
    }

    public void addPreview(PathEntry preview) {
        MethodRecorder.i(3215);
        this.onlineProperties.addPreview(preview);
        MethodRecorder.o(3215);
    }

    public void addSubResources(RelatedResource subResource) {
        MethodRecorder.i(3230);
        this.localProperties.addSubResources(subResource);
        MethodRecorder.o(3230);
    }

    public void addThumbnail(PathEntry thumbnail) {
        MethodRecorder.i(3199);
        this.onlineProperties.addThumbnail(thumbnail);
        MethodRecorder.o(3199);
    }

    public boolean canDownload() {
        MethodRecorder.i(3164);
        if (getOriginPrice() == 0) {
            MethodRecorder.o(3164);
            return true;
        }
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(3164);
        return zIsProductBought;
    }

    public void clearBuildInPreviews() {
        MethodRecorder.i(3190);
        this.localProperties.clearBuildInPreviews();
        MethodRecorder.o(3190);
    }

    public void clearBuildInPreviewsMap() {
        MethodRecorder.i(3196);
        this.localProperties.clearBuildInPreviewsMap();
        MethodRecorder.o(3196);
    }

    public void clearBuildInThumbnails() {
        MethodRecorder.i(3182);
        this.localProperties.clearBuildInThumbnails();
        MethodRecorder.o(3182);
    }

    public void clearExtraMeta() {
        MethodRecorder.i(3261);
        this.extraMeta.clear();
        MethodRecorder.o(3261);
    }

    public synchronized void clearLocalProperties() {
        MethodRecorder.i(3137);
        this.localProperties = new ResourceLocalProperties();
        MethodRecorder.o(3137);
    }

    public synchronized void clearOnlineProperties() {
        MethodRecorder.i(3138);
        this.onlineProperties = new ResourceOnlineProperties();
        MethodRecorder.o(3138);
    }

    public void clearParentResources() {
        MethodRecorder.i(3226);
        this.localProperties.clearParentResources();
        MethodRecorder.o(3226);
    }

    public void clearPreviews() {
        MethodRecorder.i(3216);
        this.onlineProperties.clearPreviews();
        MethodRecorder.o(3216);
    }

    public void clearSubResources() {
        MethodRecorder.i(3231);
        this.localProperties.clearSubResources();
        MethodRecorder.o(3231);
    }

    public void clearThumbnails() {
        MethodRecorder.i(3200);
        this.onlineProperties.clearThumbnails();
        MethodRecorder.o(3200);
    }

    public int getAllFrameCount() {
        MethodRecorder.i(3210);
        int allFrameCount = this.localProperties.getInfo().getAllFrameCount();
        MethodRecorder.o(3210);
        return allFrameCount;
    }

    public String getAssemblyId() {
        MethodRecorder.i(3147);
        String assemblyId = this.onlineProperties.getAssemblyId();
        MethodRecorder.o(3147);
        return assemblyId;
    }

    public List<String> getBuildInPreviews() {
        MethodRecorder.i(3188);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews();
        MethodRecorder.o(3188);
        return buildInPreviews;
    }

    public Map<String, List<String>> getBuildInPreviewsMap() {
        MethodRecorder.i(3191);
        Map<String, List<String>> buildInPreviewsMap = this.localProperties.getBuildInPreviewsMap();
        MethodRecorder.o(3191);
        return buildInPreviewsMap;
    }

    public List<String> getBuildInThumbnails() {
        MethodRecorder.i(3180);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails();
        MethodRecorder.o(3180);
        return buildInThumbnails;
    }

    public Map<String, List<String>> getBuildInThumbnailsMap() {
        MethodRecorder.i(3183);
        Map<String, List<String>> buildInThumbnailsMap = this.localProperties.getBuildInThumbnailsMap();
        MethodRecorder.o(3183);
        return buildInThumbnailsMap;
    }

    public String getCategory() {
        MethodRecorder.i(3246);
        String category = this.onlineProperties.getCategory();
        MethodRecorder.o(3246);
        return category;
    }

    public String getContentPath() {
        MethodRecorder.i(3236);
        String contentPath = this.localProperties.getContentPath();
        MethodRecorder.o(3236);
        return contentPath;
    }

    public DepthDefaultSource getDepthDefaultSource() {
        MethodRecorder.i(3289);
        DepthDefaultSource depthDefaultSource = this.depthDefaultSource;
        MethodRecorder.o(3289);
        return depthDefaultSource;
    }

    public int getDisCent() {
        MethodRecorder.i(3157);
        int disCent = this.onlineProperties.getDisCent();
        MethodRecorder.o(3157);
        return disCent;
    }

    public int getDisPer() {
        MethodRecorder.i(3159);
        int disPer = this.onlineProperties.getDisPer();
        MethodRecorder.o(3159);
        return disPer;
    }

    public String getDownloadPath() {
        MethodRecorder.i(3240);
        String downloadPath = this.onlineProperties.getDownloadPath();
        MethodRecorder.o(3240);
        return downloadPath;
    }

    public Map<String, String> getExtraMeta() {
        MethodRecorder.i(3256);
        Map<String, String> map = this.extraMeta;
        MethodRecorder.o(3256);
        return map;
    }

    public ArrayList<Integer> getFontWeightList() {
        MethodRecorder.i(3270);
        ArrayList<Integer> fontWeightList = this.onlineProperties.getFontWeightList();
        MethodRecorder.o(3270);
        return fontWeightList;
    }

    public String getFormatFontWeightList() {
        MethodRecorder.i(3271);
        String strD = o2.d(this.onlineProperties.getFontWeightList(), ",");
        MethodRecorder.o(3271);
        return strD;
    }

    public int getFrameRate() {
        MethodRecorder.i(3208);
        int rate = this.localProperties.getInfo().getRate();
        MethodRecorder.o(3208);
        return rate;
    }

    public String getHash() {
        MethodRecorder.i(3176);
        String hash = this.localProperties.getHash();
        MethodRecorder.o(3176);
        return hash;
    }

    public PathEntry getHeaderDescPic() {
        MethodRecorder.i(3219);
        PathEntry headerDescPic = this.onlineProperties.getHeaderDescPic();
        MethodRecorder.o(3219);
        return headerDescPic;
    }

    public int getIconCount() {
        MethodRecorder.i(3221);
        int iconCount = this.onlineProperties.getIconCount();
        MethodRecorder.o(3221);
        return iconCount;
    }

    public String getInnerTags() {
        MethodRecorder.i(3295);
        String innerTags = this.onlineProperties.getInnerTags();
        MethodRecorder.o(3295);
        return innerTags;
    }

    public boolean getIsRearScreenNeedLogin() {
        MethodRecorder.i(3299);
        boolean isRearScreenNeedLogin = this.localProperties.getInfo().getIsRearScreenNeedLogin();
        MethodRecorder.o(3299);
        return isRearScreenNeedLogin;
    }

    public LinkedResource getLinkedResource() {
        MethodRecorder.i(3287);
        LinkedResource linkedResource = this.linkedResource;
        MethodRecorder.o(3287);
        return linkedResource;
    }

    public String getLocalId() {
        MethodRecorder.i(3143);
        String localId = this.localProperties.getLocalId();
        MethodRecorder.o(3143);
        return localId;
    }

    public ResourceInfo getLocalInfo() {
        MethodRecorder.i(3248);
        ResourceInfo info = this.localProperties.getInfo();
        MethodRecorder.o(3248);
        return info;
    }

    public int getLocalPlatform() {
        MethodRecorder.i(3174);
        if (TextUtils.isEmpty(getContentPath()) || !(getContentPath().startsWith(c.su) || getContentPath().startsWith(c.Pu) || getContentPath().startsWith(c.Ju))) {
            int platform = this.localProperties.getInfo().getPlatform();
            MethodRecorder.o(3174);
            return platform;
        }
        int i10 = f.GA;
        MethodRecorder.o(3174);
        return i10;
    }

    public PathEntry getMainDescPic() {
        MethodRecorder.i(3217);
        PathEntry mainDescPic = this.onlineProperties.getMainDescPic();
        MethodRecorder.o(3217);
        return mainDescPic;
    }

    public String getMaskPath() {
        MethodRecorder.i(3276);
        String maskPath = this.localProperties.getMaskPath();
        MethodRecorder.o(3276);
        return maskPath;
    }

    public int getMattingMode() {
        MethodRecorder.i(3285);
        int mattingMode = this.localProperties.getMattingMode();
        MethodRecorder.o(3285);
        return mattingMode;
    }

    public String getMetaPath() {
        MethodRecorder.i(3234);
        String metaPath = this.localProperties.getMetaPath();
        MethodRecorder.o(3234);
        return metaPath;
    }

    public float getMiuiAdapterVersion() {
        MethodRecorder.i(3267);
        float miuiAdapterVersion = this.localProperties.getInfo().getMiuiAdapterVersion();
        if (miuiAdapterVersion <= 0.0f) {
            miuiAdapterVersion = this.onlineProperties.getInfo().getMiuiAdapterVersion();
        }
        MethodRecorder.o(3267);
        return miuiAdapterVersion;
    }

    public long getModifiedTime() {
        MethodRecorder.i(3178);
        long modifiedTime = this.localProperties.getModifiedTime();
        MethodRecorder.o(3178);
        return modifiedTime;
    }

    public String getMoneyInfo() {
        MethodRecorder.i(3153);
        String moneyInfo = this.onlineProperties.getMoneyInfo();
        MethodRecorder.o(3153);
        return moneyInfo;
    }

    public String getOnlineId() {
        MethodRecorder.i(3145);
        String onlineId = this.onlineProperties.getOnlineId();
        MethodRecorder.o(3145);
        return onlineId;
    }

    public ResourceInfo getOnlineInfo() {
        MethodRecorder.i(3250);
        ResourceInfo info = this.onlineProperties.getInfo();
        MethodRecorder.o(3250);
        return info;
    }

    public String getOnlinePath() {
        MethodRecorder.i(3244);
        if (this.linkedResource != null) {
            String videoUrl = this.linkedResource.getVideoUrl();
            MethodRecorder.o(3244);
            return videoUrl;
        }
        String onlinePath = this.onlineProperties.getOnlinePath();
        MethodRecorder.o(3244);
        return onlinePath;
    }

    public int getOriginPrice() {
        MethodRecorder.i(3155);
        int originPrice = this.onlineProperties.getOriginPrice();
        MethodRecorder.o(3155);
        return originPrice;
    }

    public List<RelatedResource> getParentResources() {
        MethodRecorder.i(3223);
        List<RelatedResource> parentResources = this.localProperties.getParentResources();
        MethodRecorder.o(3223);
        return parentResources;
    }

    public List<PathEntry> getPreviews() {
        MethodRecorder.i(3201);
        List<PathEntry> previews = this.onlineProperties.getPreviews();
        MethodRecorder.o(3201);
        return previews;
    }

    public String getProductId() {
        MethodRecorder.i(3149);
        String productId = this.onlineProperties.getProductId();
        MethodRecorder.o(3149);
        return productId;
    }

    public int getProductPrice() {
        MethodRecorder.i(3151);
        int productPrice = this.onlineProperties.getProductPrice();
        MethodRecorder.o(3151);
        return productPrice;
    }

    public String getProductType() {
        MethodRecorder.i(3264);
        String productType = this.onlineProperties.getProductType();
        MethodRecorder.o(3264);
        return productType;
    }

    public String getProvisionImageUrl() {
        MethodRecorder.i(3265);
        String provisionImageUrl = this.onlineProperties.getProvisionImageUrl();
        MethodRecorder.o(3265);
        return provisionImageUrl;
    }

    public ResourceLocalProperties.ResourceStorageType getResourceStorageType() {
        MethodRecorder.i(3232);
        ResourceLocalProperties.ResourceStorageType resourceStorageType = this.localProperties.getResourceStorageType();
        MethodRecorder.o(3232);
        return resourceStorageType;
    }

    public String getRightsPath() {
        MethodRecorder.i(3238);
        String rightsPath = this.localProperties.getRightsPath();
        MethodRecorder.o(3238);
        return rightsPath;
    }

    public float getScore() {
        MethodRecorder.i(3161);
        float score = this.onlineProperties.getScore();
        MethodRecorder.o(3161);
        return score;
    }

    public int getSmallFrameCount() {
        MethodRecorder.i(3212);
        int smallFrameCount = this.localProperties.getInfo().getSmallFrameCount();
        MethodRecorder.o(3212);
        return smallFrameCount;
    }

    public int getStiffness() {
        MethodRecorder.i(3214);
        int stiffness = this.localProperties.getInfo().getStiffness();
        MethodRecorder.o(3214);
        return stiffness;
    }

    @q0
    public RelatedResource getSubResource(@q0 String resourceCode) {
        MethodRecorder.i(3228);
        if (TextUtils.isEmpty(resourceCode)) {
            MethodRecorder.o(3228);
            return null;
        }
        for (RelatedResource relatedResource : getSubResources()) {
            if (resourceCode.equals(relatedResource.getResourceCode())) {
                MethodRecorder.o(3228);
                return relatedResource;
            }
        }
        MethodRecorder.o(3228);
        return null;
    }

    public List<RelatedResource> getSubResources() {
        MethodRecorder.i(3227);
        List<RelatedResource> subResources = this.localProperties.getSubResources();
        MethodRecorder.o(3227);
        return subResources;
    }

    public String getTags() {
        MethodRecorder.i(3252);
        ResourceInfo onlineInfo = getOnlineInfo() != null ? getOnlineInfo() : getLocalInfo();
        String tags = onlineInfo != null ? onlineInfo.getTags() : "";
        MethodRecorder.o(3252);
        return tags;
    }

    public List<PathEntry> getThumbnails() {
        MethodRecorder.i(3197);
        List<PathEntry> thumbnails = this.onlineProperties.getThumbnails();
        MethodRecorder.o(3197);
        return thumbnails;
    }

    public String getTitle() {
        MethodRecorder.i(3253);
        String title = this.onlineProperties.getInfo().getTitle();
        if (title == null) {
            title = this.localProperties.getInfo().getTitle();
        }
        MethodRecorder.o(3253);
        return title;
    }

    public String getTrialButtonTitle() {
        MethodRecorder.i(3166);
        String trialButtonTitle = this.onlineProperties.getTrialButtonTitle();
        MethodRecorder.o(3166);
        return trialButtonTitle;
    }

    public String getTrialDialogMessage() {
        MethodRecorder.i(3170);
        String trialDialogMessage = this.onlineProperties.getTrialDialogMessage();
        MethodRecorder.o(3170);
        return trialDialogMessage;
    }

    public String getTrialDialogTitle() {
        MethodRecorder.i(3168);
        String trialDialogTitle = this.onlineProperties.getTrialDialogTitle();
        MethodRecorder.o(3168);
        return trialDialogTitle;
    }

    public long getTrialTime() {
        MethodRecorder.i(3172);
        long trialTime = this.onlineProperties.getTrialTime();
        MethodRecorder.o(3172);
        return trialTime;
    }

    public String getVideoPath() {
        MethodRecorder.i(3279);
        String videoPath = this.localProperties.getVideoPath();
        MethodRecorder.o(3279);
        return videoPath;
    }

    public Pair<String, String> getVideoUrl() {
        MethodRecorder.i(3204);
        Pair<String, String> videoUrl = this.onlineProperties.getVideoUrl();
        MethodRecorder.o(3204);
        return videoUrl;
    }

    public int getWallpaperStyle() {
        MethodRecorder.i(3293);
        int wallpaperStyle = this.localProperties.getInfo().getWallpaperStyle();
        MethodRecorder.o(3293);
        return wallpaperStyle;
    }

    public String getWallpaperType() {
        MethodRecorder.i(3281);
        String wallpaperType = this.localProperties.getWallpaperType();
        MethodRecorder.o(3281);
        return wallpaperType;
    }

    public boolean hasCheckBoughtStatus() {
        MethodRecorder.i(3283);
        boolean zIsCheckBoughtStatus = this.onlineProperties.isCheckBoughtStatus();
        MethodRecorder.o(3283);
        return zIsCheckBoughtStatus;
    }

    public boolean hasVideo() {
        MethodRecorder.i(3203);
        boolean zHasVideo = this.onlineProperties.hasVideo();
        MethodRecorder.o(3203);
        return zHasVideo;
    }

    public boolean isAuthorizedResource() {
        MethodRecorder.i(3262);
        boolean zIsProductBought = isProductBought();
        MethodRecorder.o(3262);
        return zIsProductBought;
    }

    public boolean isCanNotPlay() {
        MethodRecorder.i(3242);
        boolean zBooleanValue = Boolean.valueOf(getLocalInfo().getExtraMeta(f.hD, "false")).booleanValue();
        MethodRecorder.o(3242);
        return zBooleanValue;
    }

    public boolean isPreCutsRes() {
        MethodRecorder.i(3275);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType();
        MethodRecorder.o(3275);
        return z10;
    }

    public boolean isProductBought() {
        MethodRecorder.i(3163);
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(3163);
        return zIsProductBought;
    }

    public boolean isSupportFullScreenAod() {
        MethodRecorder.i(3291);
        boolean z10 = this.isSupportFullScreenAod;
        MethodRecorder.o(3291);
        return z10;
    }

    public boolean isSystemOrPreCutsRes() {
        MethodRecorder.i(3274);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType() || ResourceLocalProperties.ResourceStorageType.SYSTEM == this.localProperties.getResourceStorageType();
        MethodRecorder.o(3274);
        return z10;
    }

    public synchronized void mergeLocalProperties(Resource r10) {
        MethodRecorder.i(3140);
        this.localProperties.updateFrom(r10.localProperties);
        MethodRecorder.o(3140);
    }

    public synchronized void mergeOnlineProperties(Resource r10) {
        MethodRecorder.i(3141);
        this.onlineProperties.updateFrom(r10.onlineProperties);
        MethodRecorder.o(3141);
    }

    public void putBuildInPreviews(String key, List<String> value) {
        MethodRecorder.i(3195);
        this.localProperties.putBuildInPreviews(key, value);
        MethodRecorder.o(3195);
    }

    public void putBuildInThumbnails(String key, List<String> value) {
        MethodRecorder.i(3187);
        this.localProperties.putBuildInThumbnails(key, value);
        MethodRecorder.o(3187);
    }

    public void putExtraMeta(String key, String value) {
        MethodRecorder.i(3260);
        this.extraMeta.put(key, value);
        MethodRecorder.o(3260);
    }

    public synchronized void reset() {
        MethodRecorder.i(3139);
        clearLocalProperties();
        clearOnlineProperties();
        clearExtraMeta();
        MethodRecorder.o(3139);
    }

    public void setAllFrameCount(int frameCount) {
        MethodRecorder.i(3209);
        this.localProperties.getInfo().setAllFrameCount(frameCount);
        MethodRecorder.o(3209);
    }

    public void setAssemblyId(String assemblyId) {
        MethodRecorder.i(3148);
        this.onlineProperties.setAssemblyId(assemblyId);
        MethodRecorder.o(3148);
    }

    public void setBuildInPreviews(List<String> buildInPreviews) {
        MethodRecorder.i(3189);
        w2.g(buildInPreviews, this);
        this.localProperties.setBuildInPreviews(buildInPreviews);
        MethodRecorder.o(3189);
    }

    public void setBuildInPreviewsMap(Map<String, List<String>> buildInPreviewsMap) {
        MethodRecorder.i(3192);
        this.localProperties.setBuildInPreviewsMap(buildInPreviewsMap);
        MethodRecorder.o(3192);
    }

    public void setBuildInThumbnails(List<String> buildInThumbnails) {
        MethodRecorder.i(3181);
        w2.g(buildInThumbnails, this);
        this.localProperties.setBuildInThumbnails(buildInThumbnails);
        MethodRecorder.o(3181);
    }

    public void setBuildInThumbnailsMap(Map<String, List<String>> buildInThumbnailsMap) {
        MethodRecorder.i(3184);
        this.localProperties.setBuildInThumbnailsMap(buildInThumbnailsMap);
        MethodRecorder.o(3184);
    }

    public void setCanNotPlay(boolean canNotPlay) {
        MethodRecorder.i(3243);
        getLocalInfo().putExtraMeta(f.hD, String.valueOf(canNotPlay));
        MethodRecorder.o(3243);
    }

    public void setCategory(String category) {
        MethodRecorder.i(3247);
        this.onlineProperties.setCategory(category);
        MethodRecorder.o(3247);
    }

    public void setCheckBoughtStatus(boolean checkBoughtStatus) {
        MethodRecorder.i(3282);
        this.onlineProperties.setCheckBoughtStatus(checkBoughtStatus);
        MethodRecorder.o(3282);
    }

    public void setContentPath(String contentPath) {
        MethodRecorder.i(3237);
        this.localProperties.setContentPath(contentPath);
        MethodRecorder.o(3237);
    }

    public void setDepthDefaultSource(DepthDefaultSource depthDefaultSource) {
        MethodRecorder.i(3290);
        this.depthDefaultSource = depthDefaultSource;
        MethodRecorder.o(3290);
    }

    public void setDisCent(int discountPrice) {
        MethodRecorder.i(3158);
        this.onlineProperties.setDisCent(discountPrice);
        MethodRecorder.o(3158);
    }

    public void setDisPer(int discountPercent) {
        MethodRecorder.i(3160);
        this.onlineProperties.setDisPer(discountPercent);
        MethodRecorder.o(3160);
    }

    public void setDownloadPath(String downloadPath) {
        MethodRecorder.i(3241);
        this.onlineProperties.setDownloadPath(downloadPath);
        MethodRecorder.o(3241);
    }

    public void setExtraMeta(Map<String, String> extraMeta) {
        MethodRecorder.i(3257);
        this.extraMeta = extraMeta;
        MethodRecorder.o(3257);
    }

    public void setFontWeightList(ArrayList<Integer> fontWeightList) {
        MethodRecorder.i(3269);
        this.onlineProperties.setFontWeightList(fontWeightList);
        MethodRecorder.o(3269);
    }

    public void setFormatFontWeightList(String formatFontWeightList) {
        MethodRecorder.i(3272);
        this.onlineProperties.setFontWeightList(o2.f(formatFontWeightList, ","));
        MethodRecorder.o(3272);
    }

    public void setFrameRate(int frameRate) {
        MethodRecorder.i(3207);
        this.localProperties.getInfo().setRate(frameRate);
        MethodRecorder.o(3207);
    }

    public void setHash(String hash) {
        MethodRecorder.i(3177);
        this.localProperties.setHash(hash);
        MethodRecorder.o(3177);
    }

    public void setHeaderDescPic(PathEntry headerDescPic) {
        MethodRecorder.i(3220);
        this.onlineProperties.setHeaderDescPic(headerDescPic);
        MethodRecorder.o(3220);
    }

    public void setIconCount(int iconCount) {
        MethodRecorder.i(3222);
        this.onlineProperties.setIconCount(iconCount);
        MethodRecorder.o(3222);
    }

    public void setInnerTags(String innerTags) {
        MethodRecorder.i(3296);
        this.onlineProperties.setInnerTags(innerTags);
        MethodRecorder.o(3296);
    }

    public void setIsRearScreenNeedLogin(boolean isRearScreenNeedLogin) {
        MethodRecorder.i(3298);
        this.localProperties.getInfo().setIsRearScreenNeedLogin(isRearScreenNeedLogin);
        MethodRecorder.o(3298);
    }

    public void setLinkedResource(LinkedResource linkedResource) {
        MethodRecorder.i(3288);
        this.linkedResource = linkedResource;
        MethodRecorder.o(3288);
    }

    public void setLivePhotoInfo(String wallpaperPath, String videoPath) {
        MethodRecorder.i(3284);
        setContentPath(wallpaperPath);
        setVideoPath(videoPath);
        setWallpaperType("livephoto");
        MethodRecorder.o(3284);
    }

    public void setLocalId(String localId) {
        MethodRecorder.i(3144);
        this.localProperties.setLocalId(localId);
        MethodRecorder.o(3144);
    }

    public void setLocalInfo(ResourceInfo info) {
        MethodRecorder.i(3249);
        this.localProperties.setInfo(info);
        MethodRecorder.o(3249);
    }

    public void setLocalPlatform(int platform) {
        MethodRecorder.i(3175);
        this.localProperties.getInfo().setPlatform(platform);
        MethodRecorder.o(3175);
    }

    public void setLocalTitle(String localTitle) {
        MethodRecorder.i(3255);
        if (TextUtils.isEmpty(localTitle)) {
            MethodRecorder.o(3255);
        } else {
            this.localProperties.getInfo().setTitle(localTitle);
            MethodRecorder.o(3255);
        }
    }

    public void setMainDescPic(PathEntry mainDescPic) {
        MethodRecorder.i(3218);
        this.onlineProperties.setMainDescPic(mainDescPic);
        MethodRecorder.o(3218);
    }

    public void setMaskPath(String maskPath) {
        MethodRecorder.i(3277);
        this.localProperties.setMaskPath(maskPath);
        MethodRecorder.o(3277);
    }

    public void setMattingMode(int mattingMode) {
        MethodRecorder.i(3286);
        this.localProperties.setMattingMode(mattingMode);
        MethodRecorder.o(3286);
    }

    public void setMetaPath(String metaPath) {
        MethodRecorder.i(3235);
        this.localProperties.setMetaPath(metaPath);
        MethodRecorder.o(3235);
    }

    public void setMiuiAdapterVersion(float miuiAdapterVersion) {
        MethodRecorder.i(3268);
        this.localProperties.getInfo().setMiuiAdapterVersion(miuiAdapterVersion);
        MethodRecorder.o(3268);
    }

    public void setModifiedTime(long modifiedTime) {
        MethodRecorder.i(3179);
        this.localProperties.setModifiedTime(modifiedTime);
        MethodRecorder.o(3179);
    }

    public void setMoneyInfo(String moneyInfo) {
        MethodRecorder.i(3154);
        this.onlineProperties.setMoneyInfo(moneyInfo);
        MethodRecorder.o(3154);
    }

    public void setOnlineId(String onlineId) {
        MethodRecorder.i(3146);
        this.onlineProperties.setOnlineId(onlineId);
        MethodRecorder.o(3146);
    }

    public void setOnlineInfo(ResourceInfo info) {
        MethodRecorder.i(3251);
        this.onlineProperties.setInfo(info);
        MethodRecorder.o(3251);
    }

    public void setOnlinePath(String onlinePath) {
        MethodRecorder.i(3245);
        this.onlineProperties.setOnlinePath(onlinePath);
        MethodRecorder.o(3245);
    }

    public void setOriginPrice(int originPrice) {
        MethodRecorder.i(3156);
        this.onlineProperties.setOriginPrice(originPrice);
        MethodRecorder.o(3156);
    }

    public void setParentResources(List<RelatedResource> parentResources) {
        MethodRecorder.i(3224);
        this.localProperties.setParentResources(parentResources);
        MethodRecorder.o(3224);
    }

    public void setPreviews(List<PathEntry> previews) {
        MethodRecorder.i(3202);
        this.onlineProperties.setPreviews(previews);
        MethodRecorder.o(3202);
    }

    public void setProductBought(boolean productBought) {
        MethodRecorder.i(3165);
        this.onlineProperties.setProductBought(productBought);
        MethodRecorder.o(3165);
    }

    public void setProductId(String productId) {
        MethodRecorder.i(3150);
        this.onlineProperties.setProductId(productId);
        MethodRecorder.o(3150);
    }

    public void setProductPrice(int productPrice) {
        MethodRecorder.i(3152);
        this.onlineProperties.setProductPrice(productPrice);
        MethodRecorder.o(3152);
    }

    public void setProductType(String productType) {
        MethodRecorder.i(3263);
        this.onlineProperties.setProductType(productType);
        MethodRecorder.o(3263);
    }

    public void setProvisionImageUrl(String provisionImageUrl) {
        MethodRecorder.i(3266);
        this.onlineProperties.setProvisionImageUrl(provisionImageUrl);
        MethodRecorder.o(3266);
    }

    public void setResourceStorageType(ResourceLocalProperties.ResourceStorageType resourceStorageType) {
        MethodRecorder.i(3233);
        this.localProperties.setResourceStorageType(resourceStorageType);
        MethodRecorder.o(3233);
    }

    public void setRightsPath(String rightsPath) {
        MethodRecorder.i(3239);
        this.localProperties.setRightsPath(rightsPath);
        MethodRecorder.o(3239);
    }

    public void setScore(float score) {
        MethodRecorder.i(3162);
        this.onlineProperties.setScore(score);
        MethodRecorder.o(3162);
    }

    public void setSensorVideoMessage(int rate, int allFrameCount, int smallFrameCount, int stiffness) {
        MethodRecorder.i(3206);
        setFrameRate(rate);
        setAllFrameCount(allFrameCount);
        setSmallFrameCount(smallFrameCount);
        setStiffness(stiffness);
        MethodRecorder.o(3206);
    }

    public void setSmallFrameCount(int frameCount) {
        MethodRecorder.i(3211);
        this.localProperties.getInfo().setSmallFrameCount(frameCount);
        MethodRecorder.o(3211);
    }

    public int setStiffness(int stiffness) {
        MethodRecorder.i(3213);
        int stiffness2 = this.localProperties.getInfo().setStiffness(stiffness);
        MethodRecorder.o(3213);
        return stiffness2;
    }

    public void setSubResources(List<RelatedResource> subResources) {
        MethodRecorder.i(3229);
        this.localProperties.setSubResources(subResources);
        MethodRecorder.o(3229);
    }

    public void setSupportFullScreenAod(boolean supportFullScreenAod) {
        MethodRecorder.i(3292);
        this.isSupportFullScreenAod = supportFullScreenAod;
        MethodRecorder.o(3292);
    }

    public void setThumbnails(List<PathEntry> thumbnails) {
        MethodRecorder.i(3198);
        this.onlineProperties.setThumbnails(thumbnails);
        MethodRecorder.o(3198);
    }

    public void setTrialButtonTitle(String trialButtonTitle) {
        MethodRecorder.i(3167);
        this.onlineProperties.setTrialButtonTitle(trialButtonTitle);
        MethodRecorder.o(3167);
    }

    public void setTrialDialogMessage(String trialDialogMessage) {
        MethodRecorder.i(3171);
        this.onlineProperties.setTrialDialogMessage(trialDialogMessage);
        MethodRecorder.o(3171);
    }

    public void setTrialDialogTitle(String trialDialogTitle) {
        MethodRecorder.i(3169);
        this.onlineProperties.setTrialDialogTitle(trialDialogTitle);
        MethodRecorder.o(3169);
    }

    public void setTrialTime(long trialTime) {
        MethodRecorder.i(3173);
        this.onlineProperties.setTrialTime(trialTime);
        MethodRecorder.o(3173);
    }

    public void setVideoPath(String videoPath) {
        MethodRecorder.i(3278);
        this.localProperties.setVideoPath(videoPath);
        MethodRecorder.o(3278);
    }

    public void setVideoUrl(String big, String small) {
        MethodRecorder.i(3205);
        this.onlineProperties.setVideoUrl(big, small);
        MethodRecorder.o(3205);
    }

    public void setWallpaperStyle(int wallpaperStyle) {
        MethodRecorder.i(3294);
        this.localProperties.getInfo().setWallpaperStyle(wallpaperStyle);
        MethodRecorder.o(3294);
    }

    public void setWallpaperType(String wallpaperType) {
        MethodRecorder.i(3280);
        this.localProperties.setWallpaperType(wallpaperType);
        MethodRecorder.o(3280);
    }

    public synchronized void updateFrom(Resource r10) {
        MethodRecorder.i(3142);
        mergeLocalProperties(r10);
        mergeOnlineProperties(r10);
        this.extraMeta.clear();
        this.extraMeta.putAll(r10.extraMeta);
        MethodRecorder.o(3142);
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public synchronized Resource m26clone() {
        Resource resource;
        MethodRecorder.i(3273);
        resource = new Resource();
        resource.updateFrom(this);
        MethodRecorder.o(3273);
        return resource;
    }

    public List<String> getBuildInPreviews(String key) {
        MethodRecorder.i(3193);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key);
        MethodRecorder.o(3193);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key) {
        MethodRecorder.i(3185);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key);
        MethodRecorder.o(3185);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key) {
        MethodRecorder.i(3258);
        String str = this.extraMeta.get(key);
        MethodRecorder.o(3258);
        return str;
    }

    public List<String> getBuildInPreviews(String key, List<String> defaultValue) {
        MethodRecorder.i(3194);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key, defaultValue);
        MethodRecorder.o(3194);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key, List<String> defaultValue) {
        MethodRecorder.i(3186);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key, defaultValue);
        MethodRecorder.o(3186);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key, String defaultValue) {
        MethodRecorder.i(3259);
        String str = this.extraMeta.get(key);
        if (str != null) {
            defaultValue = str;
        }
        MethodRecorder.o(3259);
        return defaultValue;
    }

    public String getTitle(String localization) {
        MethodRecorder.i(3254);
        String title = this.localProperties.getInfo().getTitle(localization);
        MethodRecorder.o(3254);
        return title;
    }
}
