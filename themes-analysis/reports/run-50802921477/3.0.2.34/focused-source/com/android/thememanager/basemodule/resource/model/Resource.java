package com.android.thememanager.basemodule.resource.model;

import android.text.TextUtils;
import android.util.Pair;
import androidx.annotation.p0;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.utils.r1;
import com.android.thememanager.basemodule.utils.z1;
import com.google.gson.annotations.c;
import com.miui.keyguard.editor.edit.aiwapper.b;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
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
    public static final String TYPE_RINGTONE = "RINGTONE";
    public static final String TYPE_THEME = "THEME";
    public static final String TYPE_WALLPAPER = "WALLPAPER";
    private static final long serialVersionUID = 6;
    private volatile DepthDefaultSource depthDefaultSource;
    private boolean isSupportFullScreenAod;
    private volatile LinkedResource linkedResource;

    @c("iv")
    public boolean rewardTheme;
    private ResourceLocalProperties localProperties = new ResourceLocalProperties();
    private ResourceOnlineProperties onlineProperties = new ResourceOnlineProperties();
    private Map<String, String> extraMeta = new HashMap();

    public void addParentResources(RelatedResource parentResource) {
        MethodRecorder.i(4780);
        this.localProperties.addParentResources(parentResource);
        MethodRecorder.o(4780);
    }

    public void addPreview(PathEntry preview) {
        MethodRecorder.i(4770);
        this.onlineProperties.addPreview(preview);
        MethodRecorder.o(4770);
    }

    public void addSubResources(RelatedResource subResource) {
        MethodRecorder.i(4785);
        this.localProperties.addSubResources(subResource);
        MethodRecorder.o(4785);
    }

    public void addThumbnail(PathEntry thumbnail) {
        MethodRecorder.i(4754);
        this.onlineProperties.addThumbnail(thumbnail);
        MethodRecorder.o(4754);
    }

    public boolean canDownload() {
        MethodRecorder.i(4719);
        if (getOriginPrice() == 0) {
            MethodRecorder.o(4719);
            return true;
        }
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(4719);
        return zIsProductBought;
    }

    public void clearBuildInPreviews() {
        MethodRecorder.i(4745);
        this.localProperties.clearBuildInPreviews();
        MethodRecorder.o(4745);
    }

    public void clearBuildInPreviewsMap() {
        MethodRecorder.i(4751);
        this.localProperties.clearBuildInPreviewsMap();
        MethodRecorder.o(4751);
    }

    public void clearBuildInThumbnails() {
        MethodRecorder.i(4737);
        this.localProperties.clearBuildInThumbnails();
        MethodRecorder.o(4737);
    }

    public void clearExtraMeta() {
        MethodRecorder.i(4816);
        this.extraMeta.clear();
        MethodRecorder.o(4816);
    }

    public synchronized void clearLocalProperties() {
        MethodRecorder.i(4692);
        this.localProperties = new ResourceLocalProperties();
        MethodRecorder.o(4692);
    }

    public synchronized void clearOnlineProperties() {
        MethodRecorder.i(4693);
        this.onlineProperties = new ResourceOnlineProperties();
        MethodRecorder.o(4693);
    }

    public void clearParentResources() {
        MethodRecorder.i(4781);
        this.localProperties.clearParentResources();
        MethodRecorder.o(4781);
    }

    public void clearPreviews() {
        MethodRecorder.i(4771);
        this.onlineProperties.clearPreviews();
        MethodRecorder.o(4771);
    }

    public void clearSubResources() {
        MethodRecorder.i(4786);
        this.localProperties.clearSubResources();
        MethodRecorder.o(4786);
    }

    public void clearThumbnails() {
        MethodRecorder.i(4755);
        this.onlineProperties.clearThumbnails();
        MethodRecorder.o(4755);
    }

    public int getAllFrameCount() {
        MethodRecorder.i(4765);
        int allFrameCount = this.localProperties.getInfo().getAllFrameCount();
        MethodRecorder.o(4765);
        return allFrameCount;
    }

    public String getAssemblyId() {
        MethodRecorder.i(4702);
        String assemblyId = this.onlineProperties.getAssemblyId();
        MethodRecorder.o(4702);
        return assemblyId;
    }

    public List<String> getBuildInPreviews() {
        MethodRecorder.i(4743);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews();
        MethodRecorder.o(4743);
        return buildInPreviews;
    }

    public Map<String, List<String>> getBuildInPreviewsMap() {
        MethodRecorder.i(4746);
        Map<String, List<String>> buildInPreviewsMap = this.localProperties.getBuildInPreviewsMap();
        MethodRecorder.o(4746);
        return buildInPreviewsMap;
    }

    public List<String> getBuildInThumbnails() {
        MethodRecorder.i(4735);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails();
        MethodRecorder.o(4735);
        return buildInThumbnails;
    }

    public Map<String, List<String>> getBuildInThumbnailsMap() {
        MethodRecorder.i(4738);
        Map<String, List<String>> buildInThumbnailsMap = this.localProperties.getBuildInThumbnailsMap();
        MethodRecorder.o(4738);
        return buildInThumbnailsMap;
    }

    public String getCategory() {
        MethodRecorder.i(4801);
        String category = this.onlineProperties.getCategory();
        MethodRecorder.o(4801);
        return category;
    }

    public String getContentPath() {
        MethodRecorder.i(4791);
        String contentPath = this.localProperties.getContentPath();
        MethodRecorder.o(4791);
        return contentPath;
    }

    public DepthDefaultSource getDepthDefaultSource() {
        MethodRecorder.i(4842);
        DepthDefaultSource depthDefaultSource = this.depthDefaultSource;
        MethodRecorder.o(4842);
        return depthDefaultSource;
    }

    public int getDisCent() {
        MethodRecorder.i(4712);
        int disCent = this.onlineProperties.getDisCent();
        MethodRecorder.o(4712);
        return disCent;
    }

    public int getDisPer() {
        MethodRecorder.i(4714);
        int disPer = this.onlineProperties.getDisPer();
        MethodRecorder.o(4714);
        return disPer;
    }

    public String getDownloadPath() {
        MethodRecorder.i(4795);
        String downloadPath = this.onlineProperties.getDownloadPath();
        MethodRecorder.o(4795);
        return downloadPath;
    }

    public Map<String, String> getExtraMeta() {
        MethodRecorder.i(4811);
        Map<String, String> map = this.extraMeta;
        MethodRecorder.o(4811);
        return map;
    }

    public ArrayList<Integer> getFontWeightList() {
        MethodRecorder.i(4825);
        ArrayList<Integer> fontWeightList = this.onlineProperties.getFontWeightList();
        MethodRecorder.o(4825);
        return fontWeightList;
    }

    public String getFormatFontWeightList() {
        MethodRecorder.i(4826);
        String strD = r1.d(this.onlineProperties.getFontWeightList(), ",");
        MethodRecorder.o(4826);
        return strD;
    }

    public int getFrameRate() {
        MethodRecorder.i(4763);
        int rate = this.localProperties.getInfo().getRate();
        MethodRecorder.o(4763);
        return rate;
    }

    public String getHash() {
        MethodRecorder.i(4731);
        String hash = this.localProperties.getHash();
        MethodRecorder.o(4731);
        return hash;
    }

    public PathEntry getHeaderDescPic() {
        MethodRecorder.i(4774);
        PathEntry headerDescPic = this.onlineProperties.getHeaderDescPic();
        MethodRecorder.o(4774);
        return headerDescPic;
    }

    public int getIconCount() {
        MethodRecorder.i(4776);
        int iconCount = this.onlineProperties.getIconCount();
        MethodRecorder.o(4776);
        return iconCount;
    }

    public LinkedResource getLinkedResource() {
        MethodRecorder.i(4840);
        LinkedResource linkedResource = this.linkedResource;
        MethodRecorder.o(4840);
        return linkedResource;
    }

    public String getLocalId() {
        MethodRecorder.i(4698);
        String localId = this.localProperties.getLocalId();
        MethodRecorder.o(4698);
        return localId;
    }

    public ResourceInfo getLocalInfo() {
        MethodRecorder.i(4803);
        ResourceInfo info = this.localProperties.getInfo();
        MethodRecorder.o(4803);
        return info;
    }

    public int getLocalPlatform() {
        MethodRecorder.i(4729);
        if (TextUtils.isEmpty(getContentPath()) || !(getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.Rj) || getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.mk) || getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.gk))) {
            int platform = this.localProperties.getInfo().getPlatform();
            MethodRecorder.o(4729);
            return platform;
        }
        int i10 = ThemeResourceConstants.Qp;
        MethodRecorder.o(4729);
        return i10;
    }

    public PathEntry getMainDescPic() {
        MethodRecorder.i(4772);
        PathEntry mainDescPic = this.onlineProperties.getMainDescPic();
        MethodRecorder.o(4772);
        return mainDescPic;
    }

    public String getMaskPath() {
        MethodRecorder.i(4831);
        String maskPath = this.localProperties.getMaskPath();
        MethodRecorder.o(4831);
        return maskPath;
    }

    public int getMattingMode() {
        MethodRecorder.i(4838);
        int mattingMode = this.localProperties.getMattingMode();
        MethodRecorder.o(4838);
        return mattingMode;
    }

    public String getMetaPath() {
        MethodRecorder.i(4789);
        String metaPath = this.localProperties.getMetaPath();
        MethodRecorder.o(4789);
        return metaPath;
    }

    public float getMiuiAdapterVersion() {
        MethodRecorder.i(4822);
        float miuiAdapterVersion = this.localProperties.getInfo().getMiuiAdapterVersion();
        if (miuiAdapterVersion <= 0.0f) {
            miuiAdapterVersion = this.onlineProperties.getInfo().getMiuiAdapterVersion();
        }
        MethodRecorder.o(4822);
        return miuiAdapterVersion;
    }

    public long getModifiedTime() {
        MethodRecorder.i(4733);
        long modifiedTime = this.localProperties.getModifiedTime();
        MethodRecorder.o(4733);
        return modifiedTime;
    }

    public String getMoneyInfo() {
        MethodRecorder.i(4708);
        String moneyInfo = this.onlineProperties.getMoneyInfo();
        MethodRecorder.o(4708);
        return moneyInfo;
    }

    public String getOnlineId() {
        MethodRecorder.i(4700);
        String onlineId = this.onlineProperties.getOnlineId();
        MethodRecorder.o(4700);
        return onlineId;
    }

    public ResourceInfo getOnlineInfo() {
        MethodRecorder.i(4805);
        ResourceInfo info = this.onlineProperties.getInfo();
        MethodRecorder.o(4805);
        return info;
    }

    public String getOnlinePath() {
        MethodRecorder.i(4799);
        if (this.linkedResource != null) {
            String videoUrl = this.linkedResource.getVideoUrl();
            MethodRecorder.o(4799);
            return videoUrl;
        }
        String onlinePath = this.onlineProperties.getOnlinePath();
        MethodRecorder.o(4799);
        return onlinePath;
    }

    public int getOriginPrice() {
        MethodRecorder.i(4710);
        int originPrice = this.onlineProperties.getOriginPrice();
        MethodRecorder.o(4710);
        return originPrice;
    }

    public List<RelatedResource> getParentResources() {
        MethodRecorder.i(4778);
        List<RelatedResource> parentResources = this.localProperties.getParentResources();
        MethodRecorder.o(4778);
        return parentResources;
    }

    public List<PathEntry> getPreviews() {
        MethodRecorder.i(4756);
        List<PathEntry> previews = this.onlineProperties.getPreviews();
        MethodRecorder.o(4756);
        return previews;
    }

    public String getProductId() {
        MethodRecorder.i(4704);
        String productId = this.onlineProperties.getProductId();
        MethodRecorder.o(4704);
        return productId;
    }

    public int getProductPrice() {
        MethodRecorder.i(4706);
        int productPrice = this.onlineProperties.getProductPrice();
        MethodRecorder.o(4706);
        return productPrice;
    }

    public String getProductType() {
        MethodRecorder.i(4819);
        String productType = this.onlineProperties.getProductType();
        MethodRecorder.o(4819);
        return productType;
    }

    public String getProvisionImageUrl() {
        MethodRecorder.i(4820);
        String provisionImageUrl = this.onlineProperties.getProvisionImageUrl();
        MethodRecorder.o(4820);
        return provisionImageUrl;
    }

    public ResourceLocalProperties.ResourceStorageType getResourceStorageType() {
        MethodRecorder.i(4787);
        ResourceLocalProperties.ResourceStorageType resourceStorageType = this.localProperties.getResourceStorageType();
        MethodRecorder.o(4787);
        return resourceStorageType;
    }

    public String getRightsPath() {
        MethodRecorder.i(4793);
        String rightsPath = this.localProperties.getRightsPath();
        MethodRecorder.o(4793);
        return rightsPath;
    }

    public float getScore() {
        MethodRecorder.i(4716);
        float score = this.onlineProperties.getScore();
        MethodRecorder.o(4716);
        return score;
    }

    public int getSmallFrameCount() {
        MethodRecorder.i(4767);
        int smallFrameCount = this.localProperties.getInfo().getSmallFrameCount();
        MethodRecorder.o(4767);
        return smallFrameCount;
    }

    public int getStiffness() {
        MethodRecorder.i(4769);
        int stiffness = this.localProperties.getInfo().getStiffness();
        MethodRecorder.o(4769);
        return stiffness;
    }

    @p0
    public RelatedResource getSubResource(@p0 String resourceCode) {
        MethodRecorder.i(4783);
        if (TextUtils.isEmpty(resourceCode)) {
            MethodRecorder.o(4783);
            return null;
        }
        for (RelatedResource relatedResource : getSubResources()) {
            if (resourceCode.equals(relatedResource.getResourceCode())) {
                MethodRecorder.o(4783);
                return relatedResource;
            }
        }
        MethodRecorder.o(4783);
        return null;
    }

    public List<RelatedResource> getSubResources() {
        MethodRecorder.i(4782);
        List<RelatedResource> subResources = this.localProperties.getSubResources();
        MethodRecorder.o(4782);
        return subResources;
    }

    public String getTags() {
        MethodRecorder.i(4807);
        ResourceInfo onlineInfo = getOnlineInfo() != null ? getOnlineInfo() : getLocalInfo();
        String tags = onlineInfo != null ? onlineInfo.getTags() : "";
        MethodRecorder.o(4807);
        return tags;
    }

    public List<PathEntry> getThumbnails() {
        MethodRecorder.i(4752);
        List<PathEntry> thumbnails = this.onlineProperties.getThumbnails();
        MethodRecorder.o(4752);
        return thumbnails;
    }

    public String getTitle() {
        MethodRecorder.i(4808);
        String title = this.onlineProperties.getInfo().getTitle();
        if (title == null) {
            title = this.localProperties.getInfo().getTitle();
        }
        MethodRecorder.o(4808);
        return title;
    }

    public String getTrialButtonTitle() {
        MethodRecorder.i(4721);
        String trialButtonTitle = this.onlineProperties.getTrialButtonTitle();
        MethodRecorder.o(4721);
        return trialButtonTitle;
    }

    public String getTrialDialogMessage() {
        MethodRecorder.i(4725);
        String trialDialogMessage = this.onlineProperties.getTrialDialogMessage();
        MethodRecorder.o(4725);
        return trialDialogMessage;
    }

    public String getTrialDialogTitle() {
        MethodRecorder.i(4723);
        String trialDialogTitle = this.onlineProperties.getTrialDialogTitle();
        MethodRecorder.o(4723);
        return trialDialogTitle;
    }

    public long getTrialTime() {
        MethodRecorder.i(4727);
        long trialTime = this.onlineProperties.getTrialTime();
        MethodRecorder.o(4727);
        return trialTime;
    }

    public String getVideoPath() {
        MethodRecorder.i(4834);
        String videoPath = this.localProperties.getVideoPath();
        MethodRecorder.o(4834);
        return videoPath;
    }

    public Pair<String, String> getVideoUrl() {
        MethodRecorder.i(4759);
        Pair<String, String> videoUrl = this.onlineProperties.getVideoUrl();
        MethodRecorder.o(4759);
        return videoUrl;
    }

    public int getWallpaperStyle() {
        MethodRecorder.i(4846);
        int wallpaperStyle = this.localProperties.getInfo().getWallpaperStyle();
        MethodRecorder.o(4846);
        return wallpaperStyle;
    }

    public String getWallpaperType() {
        MethodRecorder.i(4836);
        String wallpaperType = this.localProperties.getWallpaperType();
        MethodRecorder.o(4836);
        return wallpaperType;
    }

    public boolean hasVideo() {
        MethodRecorder.i(4758);
        boolean zHasVideo = this.onlineProperties.hasVideo();
        MethodRecorder.o(4758);
        return zHasVideo;
    }

    public boolean isAuthorizedResource() {
        MethodRecorder.i(4817);
        boolean zIsProductBought = isProductBought();
        MethodRecorder.o(4817);
        return zIsProductBought;
    }

    public boolean isCanNotPlay() {
        MethodRecorder.i(4797);
        boolean zBooleanValue = Boolean.valueOf(getLocalInfo().getExtraMeta(ThemeResourceConstants.ms, "false")).booleanValue();
        MethodRecorder.o(4797);
        return zBooleanValue;
    }

    public boolean isPreCutsRes() {
        MethodRecorder.i(4830);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType();
        MethodRecorder.o(4830);
        return z10;
    }

    public boolean isProductBought() {
        MethodRecorder.i(4718);
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(4718);
        return zIsProductBought;
    }

    public boolean isSupportFullScreenAod() {
        MethodRecorder.i(4844);
        boolean z10 = this.isSupportFullScreenAod;
        MethodRecorder.o(4844);
        return z10;
    }

    public boolean isSystemOrPreCutsRes() {
        MethodRecorder.i(4829);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType() || ResourceLocalProperties.ResourceStorageType.SYSTEM == this.localProperties.getResourceStorageType();
        MethodRecorder.o(4829);
        return z10;
    }

    public synchronized void mergeLocalProperties(Resource r10) {
        MethodRecorder.i(4695);
        this.localProperties.updateFrom(r10.localProperties);
        MethodRecorder.o(4695);
    }

    public synchronized void mergeOnlineProperties(Resource r10) {
        MethodRecorder.i(4696);
        this.onlineProperties.updateFrom(r10.onlineProperties);
        MethodRecorder.o(4696);
    }

    public void putBuildInPreviews(String key, List<String> value) {
        MethodRecorder.i(4750);
        this.localProperties.putBuildInPreviews(key, value);
        MethodRecorder.o(4750);
    }

    public void putBuildInThumbnails(String key, List<String> value) {
        MethodRecorder.i(4742);
        this.localProperties.putBuildInThumbnails(key, value);
        MethodRecorder.o(4742);
    }

    public void putExtraMeta(String key, String value) {
        MethodRecorder.i(4815);
        this.extraMeta.put(key, value);
        MethodRecorder.o(4815);
    }

    public synchronized void reset() {
        MethodRecorder.i(4694);
        clearLocalProperties();
        clearOnlineProperties();
        clearExtraMeta();
        MethodRecorder.o(4694);
    }

    public void setAllFrameCount(int frameCount) {
        MethodRecorder.i(4764);
        this.localProperties.getInfo().setAllFrameCount(frameCount);
        MethodRecorder.o(4764);
    }

    public void setAssemblyId(String assemblyId) {
        MethodRecorder.i(4703);
        this.onlineProperties.setAssemblyId(assemblyId);
        MethodRecorder.o(4703);
    }

    public void setBuildInPreviews(List<String> buildInPreviews) {
        MethodRecorder.i(4744);
        z1.g(buildInPreviews, this);
        this.localProperties.setBuildInPreviews(buildInPreviews);
        MethodRecorder.o(4744);
    }

    public void setBuildInPreviewsMap(Map<String, List<String>> buildInPreviewsMap) {
        MethodRecorder.i(4747);
        this.localProperties.setBuildInPreviewsMap(buildInPreviewsMap);
        MethodRecorder.o(4747);
    }

    public void setBuildInThumbnails(List<String> buildInThumbnails) {
        MethodRecorder.i(4736);
        z1.g(buildInThumbnails, this);
        this.localProperties.setBuildInThumbnails(buildInThumbnails);
        MethodRecorder.o(4736);
    }

    public void setBuildInThumbnailsMap(Map<String, List<String>> buildInThumbnailsMap) {
        MethodRecorder.i(4739);
        this.localProperties.setBuildInThumbnailsMap(buildInThumbnailsMap);
        MethodRecorder.o(4739);
    }

    public void setCanNotPlay(boolean canNotPlay) {
        MethodRecorder.i(4798);
        getLocalInfo().putExtraMeta(ThemeResourceConstants.ms, String.valueOf(canNotPlay));
        MethodRecorder.o(4798);
    }

    public void setCategory(String category) {
        MethodRecorder.i(4802);
        this.onlineProperties.setCategory(category);
        MethodRecorder.o(4802);
    }

    public void setContentPath(String contentPath) {
        MethodRecorder.i(4792);
        this.localProperties.setContentPath(contentPath);
        MethodRecorder.o(4792);
    }

    public void setDepthDefaultSource(DepthDefaultSource depthDefaultSource) {
        MethodRecorder.i(4843);
        this.depthDefaultSource = depthDefaultSource;
        MethodRecorder.o(4843);
    }

    public void setDisCent(int discountPrice) {
        MethodRecorder.i(4713);
        this.onlineProperties.setDisCent(discountPrice);
        MethodRecorder.o(4713);
    }

    public void setDisPer(int discountPercent) {
        MethodRecorder.i(4715);
        this.onlineProperties.setDisPer(discountPercent);
        MethodRecorder.o(4715);
    }

    public void setDownloadPath(String downloadPath) {
        MethodRecorder.i(4796);
        this.onlineProperties.setDownloadPath(downloadPath);
        MethodRecorder.o(4796);
    }

    public void setExtraMeta(Map<String, String> extraMeta) {
        MethodRecorder.i(4812);
        this.extraMeta = extraMeta;
        MethodRecorder.o(4812);
    }

    public void setFontWeightList(ArrayList<Integer> fontWeightList) {
        MethodRecorder.i(4824);
        this.onlineProperties.setFontWeightList(fontWeightList);
        MethodRecorder.o(4824);
    }

    public void setFormatFontWeightList(String formatFontWeightList) {
        MethodRecorder.i(4827);
        this.onlineProperties.setFontWeightList(r1.f(formatFontWeightList, ","));
        MethodRecorder.o(4827);
    }

    public void setFrameRate(int frameRate) {
        MethodRecorder.i(4762);
        this.localProperties.getInfo().setRate(frameRate);
        MethodRecorder.o(4762);
    }

    public void setHash(String hash) {
        MethodRecorder.i(4732);
        this.localProperties.setHash(hash);
        MethodRecorder.o(4732);
    }

    public void setHeaderDescPic(PathEntry headerDescPic) {
        MethodRecorder.i(4775);
        this.onlineProperties.setHeaderDescPic(headerDescPic);
        MethodRecorder.o(4775);
    }

    public void setIconCount(int iconCount) {
        MethodRecorder.i(4777);
        this.onlineProperties.setIconCount(iconCount);
        MethodRecorder.o(4777);
    }

    public void setLinkedResource(LinkedResource linkedResource) {
        MethodRecorder.i(4841);
        this.linkedResource = linkedResource;
        MethodRecorder.o(4841);
    }

    public void setLivePhotoInfo(String wallpaperPath, String videoPath) {
        MethodRecorder.i(4837);
        setContentPath(wallpaperPath);
        setVideoPath(videoPath);
        setWallpaperType("livephoto");
        MethodRecorder.o(4837);
    }

    public void setLocalId(String localId) {
        MethodRecorder.i(4699);
        this.localProperties.setLocalId(localId);
        MethodRecorder.o(4699);
    }

    public void setLocalInfo(ResourceInfo info) {
        MethodRecorder.i(4804);
        this.localProperties.setInfo(info);
        MethodRecorder.o(4804);
    }

    public void setLocalPlatform(int platform) {
        MethodRecorder.i(4730);
        this.localProperties.getInfo().setPlatform(platform);
        MethodRecorder.o(4730);
    }

    public void setLocalTitle(String localTitle) {
        MethodRecorder.i(4810);
        if (TextUtils.isEmpty(localTitle)) {
            MethodRecorder.o(4810);
        } else {
            this.localProperties.getInfo().setTitle(localTitle);
            MethodRecorder.o(4810);
        }
    }

    public void setMainDescPic(PathEntry mainDescPic) {
        MethodRecorder.i(4773);
        this.onlineProperties.setMainDescPic(mainDescPic);
        MethodRecorder.o(4773);
    }

    public void setMaskPath(String maskPath) {
        MethodRecorder.i(4832);
        this.localProperties.setMaskPath(maskPath);
        MethodRecorder.o(4832);
    }

    public void setMattingMode(int mattingMode) {
        MethodRecorder.i(4839);
        this.localProperties.setMattingMode(mattingMode);
        MethodRecorder.o(4839);
    }

    public void setMetaPath(String metaPath) {
        MethodRecorder.i(4790);
        this.localProperties.setMetaPath(metaPath);
        MethodRecorder.o(4790);
    }

    public void setMiuiAdapterVersion(float miuiAdapterVersion) {
        MethodRecorder.i(4823);
        this.localProperties.getInfo().setMiuiAdapterVersion(miuiAdapterVersion);
        MethodRecorder.o(4823);
    }

    public void setModifiedTime(long modifiedTime) {
        MethodRecorder.i(4734);
        this.localProperties.setModifiedTime(modifiedTime);
        MethodRecorder.o(4734);
    }

    public void setMoneyInfo(String moneyInfo) {
        MethodRecorder.i(4709);
        this.onlineProperties.setMoneyInfo(moneyInfo);
        MethodRecorder.o(4709);
    }

    public void setOnlineId(String onlineId) {
        MethodRecorder.i(4701);
        this.onlineProperties.setOnlineId(onlineId);
        MethodRecorder.o(4701);
    }

    public void setOnlineInfo(ResourceInfo info) {
        MethodRecorder.i(4806);
        this.onlineProperties.setInfo(info);
        MethodRecorder.o(4806);
    }

    public void setOnlinePath(String onlinePath) {
        MethodRecorder.i(b.f92428k);
        this.onlineProperties.setOnlinePath(onlinePath);
        MethodRecorder.o(b.f92428k);
    }

    public void setOriginPrice(int originPrice) {
        MethodRecorder.i(4711);
        this.onlineProperties.setOriginPrice(originPrice);
        MethodRecorder.o(4711);
    }

    public void setParentResources(List<RelatedResource> parentResources) {
        MethodRecorder.i(4779);
        this.localProperties.setParentResources(parentResources);
        MethodRecorder.o(4779);
    }

    public void setPreviews(List<PathEntry> previews) {
        MethodRecorder.i(4757);
        this.onlineProperties.setPreviews(previews);
        MethodRecorder.o(4757);
    }

    public void setProductBought(boolean productBought) {
        MethodRecorder.i(4720);
        this.onlineProperties.setProductBought(productBought);
        MethodRecorder.o(4720);
    }

    public void setProductId(String productId) {
        MethodRecorder.i(4705);
        this.onlineProperties.setProductId(productId);
        MethodRecorder.o(4705);
    }

    public void setProductPrice(int productPrice) {
        MethodRecorder.i(4707);
        this.onlineProperties.setProductPrice(productPrice);
        MethodRecorder.o(4707);
    }

    public void setProductType(String productType) {
        MethodRecorder.i(4818);
        this.onlineProperties.setProductType(productType);
        MethodRecorder.o(4818);
    }

    public void setProvisionImageUrl(String provisionImageUrl) {
        MethodRecorder.i(4821);
        this.onlineProperties.setProvisionImageUrl(provisionImageUrl);
        MethodRecorder.o(4821);
    }

    public void setResourceStorageType(ResourceLocalProperties.ResourceStorageType resourceStorageType) {
        MethodRecorder.i(4788);
        this.localProperties.setResourceStorageType(resourceStorageType);
        MethodRecorder.o(4788);
    }

    public void setRightsPath(String rightsPath) {
        MethodRecorder.i(4794);
        this.localProperties.setRightsPath(rightsPath);
        MethodRecorder.o(4794);
    }

    public void setScore(float score) {
        MethodRecorder.i(4717);
        this.onlineProperties.setScore(score);
        MethodRecorder.o(4717);
    }

    public void setSensorVideoMessage(int rate, int allFrameCount, int smallFrameCount, int stiffness) {
        MethodRecorder.i(4761);
        setFrameRate(rate);
        setAllFrameCount(allFrameCount);
        setSmallFrameCount(smallFrameCount);
        setStiffness(stiffness);
        MethodRecorder.o(4761);
    }

    public void setSmallFrameCount(int frameCount) {
        MethodRecorder.i(4766);
        this.localProperties.getInfo().setSmallFrameCount(frameCount);
        MethodRecorder.o(4766);
    }

    public int setStiffness(int stiffness) {
        MethodRecorder.i(4768);
        int stiffness2 = this.localProperties.getInfo().setStiffness(stiffness);
        MethodRecorder.o(4768);
        return stiffness2;
    }

    public void setSubResources(List<RelatedResource> subResources) {
        MethodRecorder.i(4784);
        this.localProperties.setSubResources(subResources);
        MethodRecorder.o(4784);
    }

    public void setSupportFullScreenAod(boolean supportFullScreenAod) {
        MethodRecorder.i(4845);
        this.isSupportFullScreenAod = supportFullScreenAod;
        MethodRecorder.o(4845);
    }

    public void setThumbnails(List<PathEntry> thumbnails) {
        MethodRecorder.i(4753);
        this.onlineProperties.setThumbnails(thumbnails);
        MethodRecorder.o(4753);
    }

    public void setTrialButtonTitle(String trialButtonTitle) {
        MethodRecorder.i(4722);
        this.onlineProperties.setTrialButtonTitle(trialButtonTitle);
        MethodRecorder.o(4722);
    }

    public void setTrialDialogMessage(String trialDialogMessage) {
        MethodRecorder.i(4726);
        this.onlineProperties.setTrialDialogMessage(trialDialogMessage);
        MethodRecorder.o(4726);
    }

    public void setTrialDialogTitle(String trialDialogTitle) {
        MethodRecorder.i(4724);
        this.onlineProperties.setTrialDialogTitle(trialDialogTitle);
        MethodRecorder.o(4724);
    }

    public void setTrialTime(long trialTime) {
        MethodRecorder.i(4728);
        this.onlineProperties.setTrialTime(trialTime);
        MethodRecorder.o(4728);
    }

    public void setVideoPath(String videoPath) {
        MethodRecorder.i(4833);
        this.localProperties.setVideoPath(videoPath);
        MethodRecorder.o(4833);
    }

    public void setVideoUrl(String big, String small) {
        MethodRecorder.i(4760);
        this.onlineProperties.setVideoUrl(big, small);
        MethodRecorder.o(4760);
    }

    public void setWallpaperStyle(int wallpaperStyle) {
        MethodRecorder.i(4847);
        this.localProperties.getInfo().setWallpaperStyle(wallpaperStyle);
        MethodRecorder.o(4847);
    }

    public void setWallpaperType(String wallpaperType) {
        MethodRecorder.i(4835);
        this.localProperties.setWallpaperType(wallpaperType);
        MethodRecorder.o(4835);
    }

    public synchronized void updateFrom(Resource r10) {
        MethodRecorder.i(4697);
        mergeLocalProperties(r10);
        mergeOnlineProperties(r10);
        this.extraMeta.clear();
        this.extraMeta.putAll(r10.extraMeta);
        MethodRecorder.o(4697);
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public synchronized Resource m28clone() {
        Resource resource;
        MethodRecorder.i(4828);
        resource = new Resource();
        resource.updateFrom(this);
        MethodRecorder.o(4828);
        return resource;
    }

    public List<String> getBuildInPreviews(String key) {
        MethodRecorder.i(4748);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key);
        MethodRecorder.o(4748);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key) {
        MethodRecorder.i(4740);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key);
        MethodRecorder.o(4740);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key) {
        MethodRecorder.i(4813);
        String str = this.extraMeta.get(key);
        MethodRecorder.o(4813);
        return str;
    }

    public List<String> getBuildInPreviews(String key, List<String> defaultValue) {
        MethodRecorder.i(4749);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key, defaultValue);
        MethodRecorder.o(4749);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key, List<String> defaultValue) {
        MethodRecorder.i(4741);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key, defaultValue);
        MethodRecorder.o(4741);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key, String defaultValue) {
        MethodRecorder.i(4814);
        String str = this.extraMeta.get(key);
        if (str != null) {
            defaultValue = str;
        }
        MethodRecorder.o(4814);
        return defaultValue;
    }

    public String getTitle(String localization) {
        MethodRecorder.i(4809);
        String title = this.localProperties.getInfo().getTitle(localization);
        MethodRecorder.o(4809);
        return title;
    }
}
