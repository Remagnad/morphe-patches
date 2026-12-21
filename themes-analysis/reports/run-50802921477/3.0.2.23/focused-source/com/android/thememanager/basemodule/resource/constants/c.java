package com.android.thememanager.basemodule.resource.constants;

import android.text.TextUtils;
import com.android.thememanager.basemodule.utils.d3;
import com.google.firebase.sessions.settings.RemoteSettings;
import miui.app.constants.ResourceBrowserConstants;
import miuix.os.f;

/* JADX INFO: loaded from: classes3.dex */
public interface c extends ResourceBrowserConstants {
    public static final String Ak = "thumbnail/";
    public static final String Bk = "preview/";
    public static final String Ck = "recommend/";
    public static final String Dk = "version";
    public static final String Ek = ".mra";
    public static final String Fk = ".mrm";
    public static final String Gk = ".mrc";
    public static final String Hk = ".zip";
    public static final String Ik = ".jpg";
    public static final String Jk = ".mp3";
    public static final String Kk = ".mp4";
    public static final String Lk = ".zip";
    public static final String Mk = ".mrf";
    public static final String Nk = ".mtz";
    public static final String Ok = "description.xml";
    public static final String Pk = "preview";
    public static final String Qk = "preview_";
    public static final String Rj = "/system/media/";
    public static final String Rk = "lockscreen_";
    public static final String Sj = "/system/media/wallpaper/";
    public static final String Sk = "launcher_";
    public static final String Tj = "/system/media/lockscreen/";
    public static final String Tk = "_v_";
    public static final String Uj = "/system/media/wallpaper/wallpaper_group";
    public static final String Uk = "^(preview|[a-z]{2}_[A-Z]{2})_([0-9a-zA-Z_]+)_([0-9]+)\\.(png|jpg)$";
    public static final String Vj = "/system/media/wallpaper/wallpaper_group_flip_outer";
    public static final String Vk = "%s_%s_";
    public static final String Wj = "/system/media/wallpaper/fold_wallpaper_group";
    public static final String Wk = "%s_%s_small_";
    public static final String Xj = "/system/media/wallpaper/fold_wallpaper_group/default_sensor_wallpaper_config.json";
    public static final String Xk = "preview";
    public static final String Yj = "/system/media/wallpaper/sysui_editor_wallpaper_group";
    public static final String Yk = "cover";
    public static final String Zj = "/system/media/wallpaper/sysui_editor_wallpaper_group/enable_video_depth";
    public static final String Zk = ".tmpXres";
    public static final String ak = "/system/media/audio/ringtones/";
    public static final String al = "theme";
    public static final String bk = "/system/media/audio/notifications/";
    public static final String bl = "title";
    public static final String ck = "/system/media/audio/alarms/";
    public static final String cl = "description";
    public static final String dk = "custHolder";
    public static final String dl = "author";
    public static final String ek;
    public static final String el = "designer";
    public static final String fk;
    public static final String fl = "version";
    public static final String gk;
    public static final String gl = "platform";
    public static final String hk;
    public static final String hl = ".import";
    public static final String ik;
    public static final int il = 30;
    public static final String jk;
    public static final int jl = 100;
    public static final String kk;
    public static final String kl = "_&_";
    public static final String lk;
    public static final String ll = "rightsDescription";
    public static final String mk = "/system/media/wallpaper/precust_wallpaper/";
    public static final long ml = 52428800;
    public static final String nk = ".cache/resource/";
    public static final long nl = 52428800;
    public static final String ok = ".temp/";
    public static final int ol = 90;
    public static final String pk = ".data/";
    public static final int pl = 90;
    public static final String qk = "meta/";
    public static final int ql = 90;
    public static final String rk = "content/";
    public static final int rl = 70;
    public static final String sk = "rights/";
    public static final int sl = 100;
    public static final String tk = "preview/";
    public static final String tl = "da39a3ee5e6b4b0d3255bfef95601890afd80709";
    public static final String uk = "download/";
    public static final int ul = 1;
    public static final String vk = "list/";
    public static final float vl = 0.52f;
    public static final String wk = "detail/";
    public static final String wl = "com.android.thememanager.fileprovider";
    public static final String xk = "page/";
    public static final String xl = "/system/media/wallpaper/ai_wallpaper";
    public static final String yk = "version/";
    public static final String zk = "hint/";
    public static final String zl = "/system/media/wallpaper/ai_wallpaper/wallpaper_config.json";

    static {
        String str;
        if (d3.c()) {
            str = "/product/opcust/";
        } else if (TextUtils.isEmpty(f.a("ro.miui.business.version", ""))) {
            str = f.b("ro.miui.has_cust_partition", false) ? "/cust/cust/" : "/data/miui/cust/";
        } else {
            str = "/product/cust/";
        }
        ek = str;
        String str2 = str + dk + RemoteSettings.f78376i;
        fk = str2;
        gk = str2 + b.f40924e;
        hk = str2 + "lockscreen/";
        ik = str2 + "audio/ringtones/";
        jk = str2 + "audio/notifications/";
        kk = str2 + "audio/alarms/";
        lk = d3.c() ? "/product/etc/precust_theme/" : "/system/etc/precust_theme/";
    }
}
