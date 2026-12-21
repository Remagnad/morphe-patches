package com.android.thememanager.basemodule.resource.model;

import android.text.TextUtils;
import android.util.Pair;
import androidx.annotation.p0;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.utils.r1;
import com.android.thememanager.basemodule.utils.z1;
import com.google.gson.annotations.c;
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
        MethodRecorder.i(2654);
        this.localProperties.addParentResources(parentResource);
        MethodRecorder.o(2654);
    }

    public void addPreview(PathEntry preview) {
        MethodRecorder.i(2644);
        this.onlineProperties.addPreview(preview);
        MethodRecorder.o(2644);
    }

    public void addSubResources(RelatedResource subResource) {
        MethodRecorder.i(2659);
        this.localProperties.addSubResources(subResource);
        MethodRecorder.o(2659);
    }

    public void addThumbnail(PathEntry thumbnail) {
        MethodRecorder.i(2628);
        this.onlineProperties.addThumbnail(thumbnail);
        MethodRecorder.o(2628);
    }

    public boolean canDownload() {
        MethodRecorder.i(2593);
        if (getOriginPrice() == 0) {
            MethodRecorder.o(2593);
            return true;
        }
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(2593);
        return zIsProductBought;
    }

    public void clearBuildInPreviews() {
        MethodRecorder.i(2619);
        this.localProperties.clearBuildInPreviews();
        MethodRecorder.o(2619);
    }

    public void clearBuildInPreviewsMap() {
        MethodRecorder.i(2625);
        this.localProperties.clearBuildInPreviewsMap();
        MethodRecorder.o(2625);
    }

    public void clearBuildInThumbnails() {
        MethodRecorder.i(2611);
        this.localProperties.clearBuildInThumbnails();
        MethodRecorder.o(2611);
    }

    public void clearExtraMeta() {
        MethodRecorder.i(2690);
        this.extraMeta.clear();
        MethodRecorder.o(2690);
    }

    public synchronized void clearLocalProperties() {
        MethodRecorder.i(2566);
        this.localProperties = new ResourceLocalProperties();
        MethodRecorder.o(2566);
    }

    public synchronized void clearOnlineProperties() {
        MethodRecorder.i(2567);
        this.onlineProperties = new ResourceOnlineProperties();
        MethodRecorder.o(2567);
    }

    public void clearParentResources() {
        MethodRecorder.i(2655);
        this.localProperties.clearParentResources();
        MethodRecorder.o(2655);
    }

    public void clearPreviews() {
        MethodRecorder.i(2645);
        this.onlineProperties.clearPreviews();
        MethodRecorder.o(2645);
    }

    public void clearSubResources() {
        MethodRecorder.i(2660);
        this.localProperties.clearSubResources();
        MethodRecorder.o(2660);
    }

    public void clearThumbnails() {
        MethodRecorder.i(2629);
        this.onlineProperties.clearThumbnails();
        MethodRecorder.o(2629);
    }

    public int getAllFrameCount() {
        MethodRecorder.i(2639);
        int allFrameCount = this.localProperties.getInfo().getAllFrameCount();
        MethodRecorder.o(2639);
        return allFrameCount;
    }

    public String getAssemblyId() {
        MethodRecorder.i(2576);
        String assemblyId = this.onlineProperties.getAssemblyId();
        MethodRecorder.o(2576);
        return assemblyId;
    }

    public List<String> getBuildInPreviews() {
        MethodRecorder.i(2617);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews();
        MethodRecorder.o(2617);
        return buildInPreviews;
    }

    public Map<String, List<String>> getBuildInPreviewsMap() {
        MethodRecorder.i(2620);
        Map<String, List<String>> buildInPreviewsMap = this.localProperties.getBuildInPreviewsMap();
        MethodRecorder.o(2620);
        return buildInPreviewsMap;
    }

    public List<String> getBuildInThumbnails() {
        MethodRecorder.i(2609);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails();
        MethodRecorder.o(2609);
        return buildInThumbnails;
    }

    public Map<String, List<String>> getBuildInThumbnailsMap() {
        MethodRecorder.i(2612);
        Map<String, List<String>> buildInThumbnailsMap = this.localProperties.getBuildInThumbnailsMap();
        MethodRecorder.o(2612);
        return buildInThumbnailsMap;
    }

    public String getCategory() {
        MethodRecorder.i(2675);
        String category = this.onlineProperties.getCategory();
        MethodRecorder.o(2675);
        return category;
    }

    public String getContentPath() {
        MethodRecorder.i(2665);
        String contentPath = this.localProperties.getContentPath();
        MethodRecorder.o(2665);
        return contentPath;
    }

    public DepthDefaultSource getDepthDefaultSource() {
        MethodRecorder.i(2716);
        DepthDefaultSource depthDefaultSource = this.depthDefaultSource;
        MethodRecorder.o(2716);
        return depthDefaultSource;
    }

    public int getDisCent() {
        MethodRecorder.i(2586);
        int disCent = this.onlineProperties.getDisCent();
        MethodRecorder.o(2586);
        return disCent;
    }

    public int getDisPer() {
        MethodRecorder.i(2588);
        int disPer = this.onlineProperties.getDisPer();
        MethodRecorder.o(2588);
        return disPer;
    }

    public String getDownloadPath() {
        MethodRecorder.i(2669);
        String downloadPath = this.onlineProperties.getDownloadPath();
        MethodRecorder.o(2669);
        return downloadPath;
    }

    public Map<String, String> getExtraMeta() {
        MethodRecorder.i(2685);
        Map<String, String> map = this.extraMeta;
        MethodRecorder.o(2685);
        return map;
    }

    public ArrayList<Integer> getFontWeightList() {
        MethodRecorder.i(2699);
        ArrayList<Integer> fontWeightList = this.onlineProperties.getFontWeightList();
        MethodRecorder.o(2699);
        return fontWeightList;
    }

    public String getFormatFontWeightList() {
        MethodRecorder.i(2700);
        String strD = r1.d(this.onlineProperties.getFontWeightList(), ",");
        MethodRecorder.o(2700);
        return strD;
    }

    public int getFrameRate() {
        MethodRecorder.i(2637);
        int rate = this.localProperties.getInfo().getRate();
        MethodRecorder.o(2637);
        return rate;
    }

    public String getHash() {
        MethodRecorder.i(2605);
        String hash = this.localProperties.getHash();
        MethodRecorder.o(2605);
        return hash;
    }

    public PathEntry getHeaderDescPic() {
        MethodRecorder.i(2648);
        PathEntry headerDescPic = this.onlineProperties.getHeaderDescPic();
        MethodRecorder.o(2648);
        return headerDescPic;
    }

    public int getIconCount() {
        MethodRecorder.i(2650);
        int iconCount = this.onlineProperties.getIconCount();
        MethodRecorder.o(2650);
        return iconCount;
    }

    public LinkedResource getLinkedResource() {
        MethodRecorder.i(2714);
        LinkedResource linkedResource = this.linkedResource;
        MethodRecorder.o(2714);
        return linkedResource;
    }

    public String getLocalId() {
        MethodRecorder.i(2572);
        String localId = this.localProperties.getLocalId();
        MethodRecorder.o(2572);
        return localId;
    }

    public ResourceInfo getLocalInfo() {
        MethodRecorder.i(2677);
        ResourceInfo info = this.localProperties.getInfo();
        MethodRecorder.o(2677);
        return info;
    }

    public int getLocalPlatform() {
        MethodRecorder.i(2603);
        if (TextUtils.isEmpty(getContentPath()) || !(getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.Rj) || getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.lk) || getContentPath().startsWith(com.android.thememanager.basemodule.resource.constants.c.fk))) {
            int platform = this.localProperties.getInfo().getPlatform();
            MethodRecorder.o(2603);
            return platform;
        }
        int i10 = ThemeResourceConstants.Pp;
        MethodRecorder.o(2603);
        return i10;
    }

    public PathEntry getMainDescPic() {
        MethodRecorder.i(2646);
        PathEntry mainDescPic = this.onlineProperties.getMainDescPic();
        MethodRecorder.o(2646);
        return mainDescPic;
    }

    public String getMaskPath() {
        MethodRecorder.i(2705);
        String maskPath = this.localProperties.getMaskPath();
        MethodRecorder.o(2705);
        return maskPath;
    }

    public int getMattingMode() {
        MethodRecorder.i(2712);
        int mattingMode = this.localProperties.getMattingMode();
        MethodRecorder.o(2712);
        return mattingMode;
    }

    public String getMetaPath() {
        MethodRecorder.i(2663);
        String metaPath = this.localProperties.getMetaPath();
        MethodRecorder.o(2663);
        return metaPath;
    }

    public float getMiuiAdapterVersion() {
        MethodRecorder.i(2696);
        float miuiAdapterVersion = this.localProperties.getInfo().getMiuiAdapterVersion();
        if (miuiAdapterVersion <= 0.0f) {
            miuiAdapterVersion = this.onlineProperties.getInfo().getMiuiAdapterVersion();
        }
        MethodRecorder.o(2696);
        return miuiAdapterVersion;
    }

    public long getModifiedTime() {
        MethodRecorder.i(2607);
        long modifiedTime = this.localProperties.getModifiedTime();
        MethodRecorder.o(2607);
        return modifiedTime;
    }

    public String getMoneyInfo() {
        MethodRecorder.i(2582);
        String moneyInfo = this.onlineProperties.getMoneyInfo();
        MethodRecorder.o(2582);
        return moneyInfo;
    }

    public String getOnlineId() {
        MethodRecorder.i(2574);
        String onlineId = this.onlineProperties.getOnlineId();
        MethodRecorder.o(2574);
        return onlineId;
    }

    public ResourceInfo getOnlineInfo() {
        MethodRecorder.i(2679);
        ResourceInfo info = this.onlineProperties.getInfo();
        MethodRecorder.o(2679);
        return info;
    }

    public String getOnlinePath() {
        MethodRecorder.i(2673);
        if (this.linkedResource != null) {
            String videoUrl = this.linkedResource.getVideoUrl();
            MethodRecorder.o(2673);
            return videoUrl;
        }
        String onlinePath = this.onlineProperties.getOnlinePath();
        MethodRecorder.o(2673);
        return onlinePath;
    }

    public int getOriginPrice() {
        MethodRecorder.i(2584);
        int originPrice = this.onlineProperties.getOriginPrice();
        MethodRecorder.o(2584);
        return originPrice;
    }

    public List<RelatedResource> getParentResources() {
        MethodRecorder.i(2652);
        List<RelatedResource> parentResources = this.localProperties.getParentResources();
        MethodRecorder.o(2652);
        return parentResources;
    }

    public List<PathEntry> getPreviews() {
        MethodRecorder.i(2630);
        List<PathEntry> previews = this.onlineProperties.getPreviews();
        MethodRecorder.o(2630);
        return previews;
    }

    public String getProductId() {
        MethodRecorder.i(2578);
        String productId = this.onlineProperties.getProductId();
        MethodRecorder.o(2578);
        return productId;
    }

    public int getProductPrice() {
        MethodRecorder.i(2580);
        int productPrice = this.onlineProperties.getProductPrice();
        MethodRecorder.o(2580);
        return productPrice;
    }

    public String getProductType() {
        MethodRecorder.i(2693);
        String productType = this.onlineProperties.getProductType();
        MethodRecorder.o(2693);
        return productType;
    }

    public String getProvisionImageUrl() {
        MethodRecorder.i(2694);
        String provisionImageUrl = this.onlineProperties.getProvisionImageUrl();
        MethodRecorder.o(2694);
        return provisionImageUrl;
    }

    public ResourceLocalProperties.ResourceStorageType getResourceStorageType() {
        MethodRecorder.i(2661);
        ResourceLocalProperties.ResourceStorageType resourceStorageType = this.localProperties.getResourceStorageType();
        MethodRecorder.o(2661);
        return resourceStorageType;
    }

    public String getRightsPath() {
        MethodRecorder.i(2667);
        String rightsPath = this.localProperties.getRightsPath();
        MethodRecorder.o(2667);
        return rightsPath;
    }

    public float getScore() {
        MethodRecorder.i(2590);
        float score = this.onlineProperties.getScore();
        MethodRecorder.o(2590);
        return score;
    }

    public int getSmallFrameCount() {
        MethodRecorder.i(2641);
        int smallFrameCount = this.localProperties.getInfo().getSmallFrameCount();
        MethodRecorder.o(2641);
        return smallFrameCount;
    }

    public int getStiffness() {
        MethodRecorder.i(2643);
        int stiffness = this.localProperties.getInfo().getStiffness();
        MethodRecorder.o(2643);
        return stiffness;
    }

    @p0
    public RelatedResource getSubResource(@p0 String resourceCode) {
        MethodRecorder.i(2657);
        if (TextUtils.isEmpty(resourceCode)) {
            MethodRecorder.o(2657);
            return null;
        }
        for (RelatedResource relatedResource : getSubResources()) {
            if (resourceCode.equals(relatedResource.getResourceCode())) {
                MethodRecorder.o(2657);
                return relatedResource;
            }
        }
        MethodRecorder.o(2657);
        return null;
    }

    public List<RelatedResource> getSubResources() {
        MethodRecorder.i(2656);
        List<RelatedResource> subResources = this.localProperties.getSubResources();
        MethodRecorder.o(2656);
        return subResources;
    }

    public String getTags() {
        MethodRecorder.i(2681);
        ResourceInfo onlineInfo = getOnlineInfo() != null ? getOnlineInfo() : getLocalInfo();
        String tags = onlineInfo != null ? onlineInfo.getTags() : "";
        MethodRecorder.o(2681);
        return tags;
    }

    public List<PathEntry> getThumbnails() {
        MethodRecorder.i(2626);
        List<PathEntry> thumbnails = this.onlineProperties.getThumbnails();
        MethodRecorder.o(2626);
        return thumbnails;
    }

    public String getTitle() {
        MethodRecorder.i(2682);
        String title = this.onlineProperties.getInfo().getTitle();
        if (title == null) {
            title = this.localProperties.getInfo().getTitle();
        }
        MethodRecorder.o(2682);
        return title;
    }

    public String getTrialButtonTitle() {
        MethodRecorder.i(2595);
        String trialButtonTitle = this.onlineProperties.getTrialButtonTitle();
        MethodRecorder.o(2595);
        return trialButtonTitle;
    }

    public String getTrialDialogMessage() {
        MethodRecorder.i(2599);
        String trialDialogMessage = this.onlineProperties.getTrialDialogMessage();
        MethodRecorder.o(2599);
        return trialDialogMessage;
    }

    public String getTrialDialogTitle() {
        MethodRecorder.i(2597);
        String trialDialogTitle = this.onlineProperties.getTrialDialogTitle();
        MethodRecorder.o(2597);
        return trialDialogTitle;
    }

    public long getTrialTime() {
        MethodRecorder.i(2601);
        long trialTime = this.onlineProperties.getTrialTime();
        MethodRecorder.o(2601);
        return trialTime;
    }

    public String getVideoPath() {
        MethodRecorder.i(2708);
        String videoPath = this.localProperties.getVideoPath();
        MethodRecorder.o(2708);
        return videoPath;
    }

    public Pair<String, String> getVideoUrl() {
        MethodRecorder.i(2633);
        Pair<String, String> videoUrl = this.onlineProperties.getVideoUrl();
        MethodRecorder.o(2633);
        return videoUrl;
    }

    public int getWallpaperStyle() {
        MethodRecorder.i(2720);
        int wallpaperStyle = this.localProperties.getInfo().getWallpaperStyle();
        MethodRecorder.o(2720);
        return wallpaperStyle;
    }

    public String getWallpaperType() {
        MethodRecorder.i(2710);
        String wallpaperType = this.localProperties.getWallpaperType();
        MethodRecorder.o(2710);
        return wallpaperType;
    }

    public boolean hasVideo() {
        MethodRecorder.i(2632);
        boolean zHasVideo = this.onlineProperties.hasVideo();
        MethodRecorder.o(2632);
        return zHasVideo;
    }

    public boolean isAuthorizedResource() {
        MethodRecorder.i(2691);
        boolean zIsProductBought = isProductBought();
        MethodRecorder.o(2691);
        return zIsProductBought;
    }

    public boolean isCanNotPlay() {
        MethodRecorder.i(2671);
        boolean zBooleanValue = Boolean.valueOf(getLocalInfo().getExtraMeta(ThemeResourceConstants.ls, "false")).booleanValue();
        MethodRecorder.o(2671);
        return zBooleanValue;
    }

    public boolean isPreCutsRes() {
        MethodRecorder.i(2704);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType();
        MethodRecorder.o(2704);
        return z10;
    }

    public boolean isProductBought() {
        MethodRecorder.i(2592);
        boolean zIsProductBought = this.onlineProperties.isProductBought();
        MethodRecorder.o(2592);
        return zIsProductBought;
    }

    public boolean isSupportFullScreenAod() {
        MethodRecorder.i(2718);
        boolean z10 = this.isSupportFullScreenAod;
        MethodRecorder.o(2718);
        return z10;
    }

    public boolean isSystemOrPreCutsRes() {
        MethodRecorder.i(2703);
        boolean z10 = ResourceLocalProperties.ResourceStorageType.PRECUST == this.localProperties.getResourceStorageType() || ResourceLocalProperties.ResourceStorageType.SYSTEM == this.localProperties.getResourceStorageType();
        MethodRecorder.o(2703);
        return z10;
    }

    public synchronized void mergeLocalProperties(Resource r10) {
        MethodRecorder.i(2569);
        this.localProperties.updateFrom(r10.localProperties);
        MethodRecorder.o(2569);
    }

    public synchronized void mergeOnlineProperties(Resource r10) {
        MethodRecorder.i(2570);
        this.onlineProperties.updateFrom(r10.onlineProperties);
        MethodRecorder.o(2570);
    }

    public void putBuildInPreviews(String key, List<String> value) {
        MethodRecorder.i(2624);
        this.localProperties.putBuildInPreviews(key, value);
        MethodRecorder.o(2624);
    }

    public void putBuildInThumbnails(String key, List<String> value) {
        MethodRecorder.i(2616);
        this.localProperties.putBuildInThumbnails(key, value);
        MethodRecorder.o(2616);
    }

    public void putExtraMeta(String key, String value) {
        MethodRecorder.i(2689);
        this.extraMeta.put(key, value);
        MethodRecorder.o(2689);
    }

    public synchronized void reset() {
        MethodRecorder.i(2568);
        clearLocalProperties();
        clearOnlineProperties();
        clearExtraMeta();
        MethodRecorder.o(2568);
    }

    public void setAllFrameCount(int frameCount) {
        MethodRecorder.i(2638);
        this.localProperties.getInfo().setAllFrameCount(frameCount);
        MethodRecorder.o(2638);
    }

    public void setAssemblyId(String assemblyId) {
        MethodRecorder.i(2577);
        this.onlineProperties.setAssemblyId(assemblyId);
        MethodRecorder.o(2577);
    }

    public void setBuildInPreviews(List<String> buildInPreviews) {
        MethodRecorder.i(2618);
        z1.g(buildInPreviews, this);
        this.localProperties.setBuildInPreviews(buildInPreviews);
        MethodRecorder.o(2618);
    }

    public void setBuildInPreviewsMap(Map<String, List<String>> buildInPreviewsMap) {
        MethodRecorder.i(2621);
        this.localProperties.setBuildInPreviewsMap(buildInPreviewsMap);
        MethodRecorder.o(2621);
    }

    public void setBuildInThumbnails(List<String> buildInThumbnails) {
        MethodRecorder.i(2610);
        z1.g(buildInThumbnails, this);
        this.localProperties.setBuildInThumbnails(buildInThumbnails);
        MethodRecorder.o(2610);
    }

    public void setBuildInThumbnailsMap(Map<String, List<String>> buildInThumbnailsMap) {
        MethodRecorder.i(2613);
        this.localProperties.setBuildInThumbnailsMap(buildInThumbnailsMap);
        MethodRecorder.o(2613);
    }

    public void setCanNotPlay(boolean canNotPlay) {
        MethodRecorder.i(2672);
        getLocalInfo().putExtraMeta(ThemeResourceConstants.ls, String.valueOf(canNotPlay));
        MethodRecorder.o(2672);
    }

    public void setCategory(String category) {
        MethodRecorder.i(2676);
        this.onlineProperties.setCategory(category);
        MethodRecorder.o(2676);
    }

    public void setContentPath(String contentPath) {
        MethodRecorder.i(2666);
        this.localProperties.setContentPath(contentPath);
        MethodRecorder.o(2666);
    }

    public void setDepthDefaultSource(DepthDefaultSource depthDefaultSource) {
        MethodRecorder.i(2717);
        this.depthDefaultSource = depthDefaultSource;
        MethodRecorder.o(2717);
    }

    public void setDisCent(int discountPrice) {
        MethodRecorder.i(2587);
        this.onlineProperties.setDisCent(discountPrice);
        MethodRecorder.o(2587);
    }

    public void setDisPer(int discountPercent) {
        MethodRecorder.i(2589);
        this.onlineProperties.setDisPer(discountPercent);
        MethodRecorder.o(2589);
    }

    public void setDownloadPath(String downloadPath) {
        MethodRecorder.i(2670);
        this.onlineProperties.setDownloadPath(downloadPath);
        MethodRecorder.o(2670);
    }

    public void setExtraMeta(Map<String, String> extraMeta) {
        MethodRecorder.i(2686);
        this.extraMeta = extraMeta;
        MethodRecorder.o(2686);
    }

    public void setFontWeightList(ArrayList<Integer> fontWeightList) {
        MethodRecorder.i(2698);
        this.onlineProperties.setFontWeightList(fontWeightList);
        MethodRecorder.o(2698);
    }

    public void setFormatFontWeightList(String formatFontWeightList) {
        MethodRecorder.i(2701);
        this.onlineProperties.setFontWeightList(r1.f(formatFontWeightList, ","));
        MethodRecorder.o(2701);
    }

    public void setFrameRate(int frameRate) {
        MethodRecorder.i(2636);
        this.localProperties.getInfo().setRate(frameRate);
        MethodRecorder.o(2636);
    }

    public void setHash(String hash) {
        MethodRecorder.i(2606);
        this.localProperties.setHash(hash);
        MethodRecorder.o(2606);
    }

    public void setHeaderDescPic(PathEntry headerDescPic) {
        MethodRecorder.i(2649);
        this.onlineProperties.setHeaderDescPic(headerDescPic);
        MethodRecorder.o(2649);
    }

    public void setIconCount(int iconCount) {
        MethodRecorder.i(2651);
        this.onlineProperties.setIconCount(iconCount);
        MethodRecorder.o(2651);
    }

    public void setLinkedResource(LinkedResource linkedResource) {
        MethodRecorder.i(2715);
        this.linkedResource = linkedResource;
        MethodRecorder.o(2715);
    }

    public void setLivePhotoInfo(String wallpaperPath, String videoPath) {
        MethodRecorder.i(2711);
        setContentPath(wallpaperPath);
        setVideoPath(videoPath);
        setWallpaperType("livephoto");
        MethodRecorder.o(2711);
    }

    public void setLocalId(String localId) {
        MethodRecorder.i(2573);
        this.localProperties.setLocalId(localId);
        MethodRecorder.o(2573);
    }

    public void setLocalInfo(ResourceInfo info) {
        MethodRecorder.i(2678);
        this.localProperties.setInfo(info);
        MethodRecorder.o(2678);
    }

    public void setLocalPlatform(int platform) {
        MethodRecorder.i(2604);
        this.localProperties.getInfo().setPlatform(platform);
        MethodRecorder.o(2604);
    }

    public void setLocalTitle(String localTitle) {
        MethodRecorder.i(2684);
        if (TextUtils.isEmpty(localTitle)) {
            MethodRecorder.o(2684);
        } else {
            this.localProperties.getInfo().setTitle(localTitle);
            MethodRecorder.o(2684);
        }
    }

    public void setMainDescPic(PathEntry mainDescPic) {
        MethodRecorder.i(2647);
        this.onlineProperties.setMainDescPic(mainDescPic);
        MethodRecorder.o(2647);
    }

    public void setMaskPath(String maskPath) {
        MethodRecorder.i(2706);
        this.localProperties.setMaskPath(maskPath);
        MethodRecorder.o(2706);
    }

    public void setMattingMode(int mattingMode) {
        MethodRecorder.i(2713);
        this.localProperties.setMattingMode(mattingMode);
        MethodRecorder.o(2713);
    }

    public void setMetaPath(String metaPath) {
        MethodRecorder.i(2664);
        this.localProperties.setMetaPath(metaPath);
        MethodRecorder.o(2664);
    }

    public void setMiuiAdapterVersion(float miuiAdapterVersion) {
        MethodRecorder.i(2697);
        this.localProperties.getInfo().setMiuiAdapterVersion(miuiAdapterVersion);
        MethodRecorder.o(2697);
    }

    public void setModifiedTime(long modifiedTime) {
        MethodRecorder.i(2608);
        this.localProperties.setModifiedTime(modifiedTime);
        MethodRecorder.o(2608);
    }

    public void setMoneyInfo(String moneyInfo) {
        MethodRecorder.i(2583);
        this.onlineProperties.setMoneyInfo(moneyInfo);
        MethodRecorder.o(2583);
    }

    public void setOnlineId(String onlineId) {
        MethodRecorder.i(2575);
        this.onlineProperties.setOnlineId(onlineId);
        MethodRecorder.o(2575);
    }

    public void setOnlineInfo(ResourceInfo info) {
        MethodRecorder.i(2680);
        this.onlineProperties.setInfo(info);
        MethodRecorder.o(2680);
    }

    public void setOnlinePath(String onlinePath) {
        MethodRecorder.i(2674);
        this.onlineProperties.setOnlinePath(onlinePath);
        MethodRecorder.o(2674);
    }

    public void setOriginPrice(int originPrice) {
        MethodRecorder.i(2585);
        this.onlineProperties.setOriginPrice(originPrice);
        MethodRecorder.o(2585);
    }

    public void setParentResources(List<RelatedResource> parentResources) {
        MethodRecorder.i(2653);
        this.localProperties.setParentResources(parentResources);
        MethodRecorder.o(2653);
    }

    public void setPreviews(List<PathEntry> previews) {
        MethodRecorder.i(2631);
        this.onlineProperties.setPreviews(previews);
        MethodRecorder.o(2631);
    }

    public void setProductBought(boolean productBought) {
        MethodRecorder.i(2594);
        this.onlineProperties.setProductBought(productBought);
        MethodRecorder.o(2594);
    }

    public void setProductId(String productId) {
        MethodRecorder.i(2579);
        this.onlineProperties.setProductId(productId);
        MethodRecorder.o(2579);
    }

    public void setProductPrice(int productPrice) {
        MethodRecorder.i(2581);
        this.onlineProperties.setProductPrice(productPrice);
        MethodRecorder.o(2581);
    }

    public void setProductType(String productType) {
        MethodRecorder.i(2692);
        this.onlineProperties.setProductType(productType);
        MethodRecorder.o(2692);
    }

    public void setProvisionImageUrl(String provisionImageUrl) {
        MethodRecorder.i(2695);
        this.onlineProperties.setProvisionImageUrl(provisionImageUrl);
        MethodRecorder.o(2695);
    }

    public void setResourceStorageType(ResourceLocalProperties.ResourceStorageType resourceStorageType) {
        MethodRecorder.i(2662);
        this.localProperties.setResourceStorageType(resourceStorageType);
        MethodRecorder.o(2662);
    }

    public void setRightsPath(String rightsPath) {
        MethodRecorder.i(2668);
        this.localProperties.setRightsPath(rightsPath);
        MethodRecorder.o(2668);
    }

    public void setScore(float score) {
        MethodRecorder.i(2591);
        this.onlineProperties.setScore(score);
        MethodRecorder.o(2591);
    }

    public void setSensorVideoMessage(int rate, int allFrameCount, int smallFrameCount, int stiffness) {
        MethodRecorder.i(2635);
        setFrameRate(rate);
        setAllFrameCount(allFrameCount);
        setSmallFrameCount(smallFrameCount);
        setStiffness(stiffness);
        MethodRecorder.o(2635);
    }

    public void setSmallFrameCount(int frameCount) {
        MethodRecorder.i(2640);
        this.localProperties.getInfo().setSmallFrameCount(frameCount);
        MethodRecorder.o(2640);
    }

    public int setStiffness(int stiffness) {
        MethodRecorder.i(2642);
        int stiffness2 = this.localProperties.getInfo().setStiffness(stiffness);
        MethodRecorder.o(2642);
        return stiffness2;
    }

    public void setSubResources(List<RelatedResource> subResources) {
        MethodRecorder.i(2658);
        this.localProperties.setSubResources(subResources);
        MethodRecorder.o(2658);
    }

    public void setSupportFullScreenAod(boolean supportFullScreenAod) {
        MethodRecorder.i(2719);
        this.isSupportFullScreenAod = supportFullScreenAod;
        MethodRecorder.o(2719);
    }

    public void setThumbnails(List<PathEntry> thumbnails) {
        MethodRecorder.i(2627);
        this.onlineProperties.setThumbnails(thumbnails);
        MethodRecorder.o(2627);
    }

    public void setTrialButtonTitle(String trialButtonTitle) {
        MethodRecorder.i(2596);
        this.onlineProperties.setTrialButtonTitle(trialButtonTitle);
        MethodRecorder.o(2596);
    }

    public void setTrialDialogMessage(String trialDialogMessage) {
        MethodRecorder.i(2600);
        this.onlineProperties.setTrialDialogMessage(trialDialogMessage);
        MethodRecorder.o(2600);
    }

    public void setTrialDialogTitle(String trialDialogTitle) {
        MethodRecorder.i(2598);
        this.onlineProperties.setTrialDialogTitle(trialDialogTitle);
        MethodRecorder.o(2598);
    }

    public void setTrialTime(long trialTime) {
        MethodRecorder.i(2602);
        this.onlineProperties.setTrialTime(trialTime);
        MethodRecorder.o(2602);
    }

    public void setVideoPath(String videoPath) {
        MethodRecorder.i(2707);
        this.localProperties.setVideoPath(videoPath);
        MethodRecorder.o(2707);
    }

    public void setVideoUrl(String big, String small) {
        MethodRecorder.i(2634);
        this.onlineProperties.setVideoUrl(big, small);
        MethodRecorder.o(2634);
    }

    public void setWallpaperStyle(int wallpaperStyle) {
        MethodRecorder.i(2721);
        this.localProperties.getInfo().setWallpaperStyle(wallpaperStyle);
        MethodRecorder.o(2721);
    }

    public void setWallpaperType(String wallpaperType) {
        MethodRecorder.i(2709);
        this.localProperties.setWallpaperType(wallpaperType);
        MethodRecorder.o(2709);
    }

    public synchronized void updateFrom(Resource r10) {
        MethodRecorder.i(2571);
        mergeLocalProperties(r10);
        mergeOnlineProperties(r10);
        this.extraMeta.clear();
        this.extraMeta.putAll(r10.extraMeta);
        MethodRecorder.o(2571);
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public synchronized Resource m28clone() {
        Resource resource;
        MethodRecorder.i(2702);
        resource = new Resource();
        resource.updateFrom(this);
        MethodRecorder.o(2702);
        return resource;
    }

    public List<String> getBuildInPreviews(String key) {
        MethodRecorder.i(2622);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key);
        MethodRecorder.o(2622);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key) {
        MethodRecorder.i(2614);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key);
        MethodRecorder.o(2614);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key) {
        MethodRecorder.i(2687);
        String str = this.extraMeta.get(key);
        MethodRecorder.o(2687);
        return str;
    }

    public List<String> getBuildInPreviews(String key, List<String> defaultValue) {
        MethodRecorder.i(2623);
        List<String> buildInPreviews = this.localProperties.getBuildInPreviews(key, defaultValue);
        MethodRecorder.o(2623);
        return buildInPreviews;
    }

    public List<String> getBuildInThumbnails(String key, List<String> defaultValue) {
        MethodRecorder.i(2615);
        List<String> buildInThumbnails = this.localProperties.getBuildInThumbnails(key, defaultValue);
        MethodRecorder.o(2615);
        return buildInThumbnails;
    }

    public String getExtraMeta(String key, String defaultValue) {
        MethodRecorder.i(2688);
        String str = this.extraMeta.get(key);
        if (str != null) {
            defaultValue = str;
        }
        MethodRecorder.o(2688);
        return defaultValue;
    }

    public String getTitle(String localization) {
        MethodRecorder.i(2683);
        String title = this.localProperties.getInfo().getTitle(localization);
        MethodRecorder.o(2683);
        return title;
    }
}
