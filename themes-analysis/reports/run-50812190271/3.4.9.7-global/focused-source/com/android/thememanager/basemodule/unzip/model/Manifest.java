package com.android.thememanager.basemodule.unzip.model;

import androidx.annotation.Keep;
import com.miui.miapm.block.core.MethodRecorder;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
@Keep
public class Manifest {
    private String aiAppExtra;
    private String appName;
    private String fontWeight;
    private String historyBizIds;
    private boolean isGame;
    private boolean isRearScreenNeedLogin;
    private boolean isThirdParties;
    private boolean isUserShared;
    private float miuiAdapterVersion;
    private int platform;
    private String productId;
    private boolean rearScreenEditable;
    private String rearScreenVersion;
    private String requiredRomVersion;
    private String screenRatio;
    private String subResourceType;
    private boolean supportAon;
    private String thmAppVersion;
    private String version;
    private int wallpaperStyle;
    private Map<String, String> authors = new HashMap();
    private Map<String, String> designers = new HashMap();
    private Map<String, String> titles = new HashMap();
    private Map<String, String> descriptions = new HashMap();

    public String getAiAppExtra() {
        MethodRecorder.i(4269);
        String str = this.aiAppExtra;
        MethodRecorder.o(4269);
        return str;
    }

    public String getAppName() {
        MethodRecorder.i(4271);
        String str = this.appName;
        MethodRecorder.o(4271);
        return str;
    }

    public String getAuthor(String key) {
        MethodRecorder.i(4235);
        String str = this.authors.get(key);
        MethodRecorder.o(4235);
        return str;
    }

    public Map<String, String> getAuthors() {
        MethodRecorder.i(4233);
        Map<String, String> map = this.authors;
        MethodRecorder.o(4233);
        return map;
    }

    public String getDescription(String key) {
        MethodRecorder.i(4247);
        String str = this.descriptions.get(key);
        MethodRecorder.o(4247);
        return str;
    }

    public Map<String, String> getDescriptions() {
        MethodRecorder.i(4245);
        Map<String, String> map = this.descriptions;
        MethodRecorder.o(4245);
        return map;
    }

    public String getDesigner(String key) {
        MethodRecorder.i(4239);
        String str = this.designers.get(key);
        MethodRecorder.o(4239);
        return str;
    }

    public Map<String, String> getDesigners() {
        MethodRecorder.i(4237);
        Map<String, String> map = this.designers;
        MethodRecorder.o(4237);
        return map;
    }

    public String getFontWeight() {
        MethodRecorder.i(4249);
        String str = this.fontWeight;
        MethodRecorder.o(4249);
        return str;
    }

    public String getHistoryBizIds() {
        MethodRecorder.i(4265);
        String str = this.historyBizIds;
        MethodRecorder.o(4265);
        return str;
    }

    public boolean getIsGame() {
        MethodRecorder.i(4267);
        boolean z10 = this.isGame;
        MethodRecorder.o(4267);
        return z10;
    }

    public boolean getIsRearScreenNeedLogin() {
        MethodRecorder.i(4273);
        boolean z10 = this.isRearScreenNeedLogin;
        MethodRecorder.o(4273);
        return z10;
    }

    public float getMiuiAdapterVersion() {
        MethodRecorder.i(4251);
        float f10 = this.miuiAdapterVersion;
        MethodRecorder.o(4251);
        return f10;
    }

    public int getPlatform() {
        MethodRecorder.i(4231);
        int i10 = this.platform;
        MethodRecorder.o(4231);
        return i10;
    }

    public String getProductId() {
        MethodRecorder.i(4255);
        String str = this.productId;
        MethodRecorder.o(4255);
        return str;
    }

    public String getRearScreenVersion() {
        MethodRecorder.i(4277);
        String str = this.rearScreenVersion;
        MethodRecorder.o(4277);
        return str;
    }

    public String getRequiredRomVersion() {
        MethodRecorder.i(4281);
        String str = this.requiredRomVersion;
        MethodRecorder.o(4281);
        return str;
    }

    public String getScreenRatio() {
        MethodRecorder.i(4229);
        String str = this.screenRatio;
        MethodRecorder.o(4229);
        return str;
    }

    public String getSubResourceType() {
        MethodRecorder.i(4258);
        String str = this.subResourceType;
        MethodRecorder.o(4258);
        return str;
    }

    public String getThmAppVersion() {
        MethodRecorder.i(4279);
        String str = this.thmAppVersion;
        MethodRecorder.o(4279);
        return str;
    }

    public String getTitle(String key) {
        MethodRecorder.i(4243);
        String str = this.titles.get(key);
        MethodRecorder.o(4243);
        return str;
    }

    public Map<String, String> getTitles() {
        MethodRecorder.i(4241);
        Map<String, String> map = this.titles;
        MethodRecorder.o(4241);
        return map;
    }

    public String getVersion() {
        MethodRecorder.i(4227);
        String str = this.version;
        MethodRecorder.o(4227);
        return str;
    }

    public int getWallpaperStyle() {
        MethodRecorder.i(4253);
        int i10 = this.wallpaperStyle;
        MethodRecorder.o(4253);
        return i10;
    }

    public boolean isRearScreenEditable() {
        MethodRecorder.i(4260);
        boolean z10 = this.rearScreenEditable;
        MethodRecorder.o(4260);
        return z10;
    }

    public boolean isSupportAon() {
        MethodRecorder.i(4263);
        boolean z10 = this.supportAon;
        MethodRecorder.o(4263);
        return z10;
    }

    public boolean isThirdParties() {
        MethodRecorder.i(4261);
        boolean z10 = this.isThirdParties;
        MethodRecorder.o(4261);
        return z10;
    }

    public boolean isUserShared() {
        MethodRecorder.i(4275);
        boolean z10 = this.isUserShared;
        MethodRecorder.o(4275);
        return z10;
    }

    public void putAuthor(String key, String value) {
        MethodRecorder.i(4236);
        this.authors.put(key, value);
        MethodRecorder.o(4236);
    }

    public void putDescription(String key, String value) {
        MethodRecorder.i(4248);
        this.descriptions.put(key, value);
        MethodRecorder.o(4248);
    }

    public void putDesigner(String key, String value) {
        MethodRecorder.i(4240);
        this.designers.put(key, value);
        MethodRecorder.o(4240);
    }

    public void putTitle(String key, String value) {
        MethodRecorder.i(4244);
        this.titles.put(key, value);
        MethodRecorder.o(4244);
    }

    public void setAiAppExtra(String aiAppExtra) {
        MethodRecorder.i(4270);
        this.aiAppExtra = aiAppExtra;
        MethodRecorder.o(4270);
    }

    public void setAppName(String appName) {
        MethodRecorder.i(4272);
        this.appName = appName;
        MethodRecorder.o(4272);
    }

    public void setAuthors(Map<String, String> authors) {
        MethodRecorder.i(4234);
        this.authors = authors;
        MethodRecorder.o(4234);
    }

    public void setDescriptions(Map<String, String> descriptions) {
        MethodRecorder.i(4246);
        this.descriptions = descriptions;
        MethodRecorder.o(4246);
    }

    public void setDesigners(Map<String, String> designers) {
        MethodRecorder.i(4238);
        this.designers = designers;
        MethodRecorder.o(4238);
    }

    public void setFontWeight(String fontWeight) {
        MethodRecorder.i(4250);
        this.fontWeight = fontWeight;
        MethodRecorder.o(4250);
    }

    public void setHistoryBizIds(String historyBizIds) {
        MethodRecorder.i(4266);
        this.historyBizIds = historyBizIds;
        MethodRecorder.o(4266);
    }

    public void setIsGame(boolean isGame) {
        MethodRecorder.i(4268);
        this.isGame = isGame;
        MethodRecorder.o(4268);
    }

    public void setIsRearScreenNeedLogin(boolean isRearScreenNeedLogin) {
        MethodRecorder.i(4274);
        this.isRearScreenNeedLogin = isRearScreenNeedLogin;
        MethodRecorder.o(4274);
    }

    public void setMiuiAdapterVersion(float miuiAdapterVersion) {
        MethodRecorder.i(4252);
        this.miuiAdapterVersion = miuiAdapterVersion;
        MethodRecorder.o(4252);
    }

    public void setPlatform(int platform) {
        MethodRecorder.i(4232);
        this.platform = platform;
        MethodRecorder.o(4232);
    }

    public void setProductId(String productId) {
        MethodRecorder.i(4256);
        this.productId = productId;
        MethodRecorder.o(4256);
    }

    public void setRearScreenEditable(boolean editable) {
        MethodRecorder.i(4259);
        this.rearScreenEditable = editable;
        MethodRecorder.o(4259);
    }

    public void setRearScreenVersion(String rearScreenVersion) {
        MethodRecorder.i(4278);
        this.rearScreenVersion = rearScreenVersion;
        MethodRecorder.o(4278);
    }

    public void setRequiredRomVersion(String requiredRomVersion) {
        MethodRecorder.i(4282);
        this.requiredRomVersion = requiredRomVersion;
        MethodRecorder.o(4282);
    }

    public void setScreenRatio(String screenRatio) {
        MethodRecorder.i(4230);
        this.screenRatio = screenRatio;
        MethodRecorder.o(4230);
    }

    public void setSubResourceType(String resourceType) {
        MethodRecorder.i(4257);
        this.subResourceType = resourceType;
        MethodRecorder.o(4257);
    }

    public void setSupportAon(boolean supportAon) {
        MethodRecorder.i(4264);
        this.supportAon = supportAon;
        MethodRecorder.o(4264);
    }

    public void setThirdParties(boolean thirdParties) {
        MethodRecorder.i(4262);
        this.isThirdParties = thirdParties;
        MethodRecorder.o(4262);
    }

    public void setThmAppVersion(String thmAppVersion) {
        MethodRecorder.i(4280);
        this.thmAppVersion = thmAppVersion;
        MethodRecorder.o(4280);
    }

    public void setTitles(Map<String, String> titles) {
        MethodRecorder.i(4242);
        this.titles = titles;
        MethodRecorder.o(4242);
    }

    public void setUserShared(boolean userShared) {
        MethodRecorder.i(4276);
        this.isUserShared = userShared;
        MethodRecorder.o(4276);
    }

    public void setVersion(String version) {
        MethodRecorder.i(4228);
        this.version = version;
        MethodRecorder.o(4228);
    }

    public void setWallpaperStyle(int wallpaperStyle) {
        MethodRecorder.i(4254);
        this.wallpaperStyle = wallpaperStyle;
        MethodRecorder.o(4254);
    }
}
