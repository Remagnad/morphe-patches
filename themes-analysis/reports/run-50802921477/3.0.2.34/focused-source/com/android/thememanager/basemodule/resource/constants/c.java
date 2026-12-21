package com.android.thememanager.basemodule.resource.constants;

import android.text.TextUtils;
import com.android.thememanager.basemodule.utils.d3;
import com.google.firebase.sessions.settings.RemoteSettings;
import miui.app.constants.ResourceBrowserConstants;
import miuix.os.f;

/* JADX INFO: loaded from: classes3.dex */
public interface c extends ResourceBrowserConstants {
    public static final String Ak = "hint/";
    public static final String Al = "/system/media/wallpaper/ai_wallpaper/wallpaper_config.json";
    public static final String Bk = "thumbnail/";
    public static final String Ck = "preview/";
    public static final String Dk = "recommend/";
    public static final String Ek = "version";
    public static final String Fk = ".mra";
    public static final String Gk = ".mrm";
    public static final String Hk = ".mrc";
    public static final String Ik = ".zip";
    public static final String Jk = ".jpg";
    public static final String Kk = ".mp3";
    public static final String Lk = ".mp4";
    public static final String Mk = ".zip";
    public static final String Nk = ".mrf";
    public static final String Ok = ".mtz";
    public static final String Pk = "description.xml";
    public static final String Qk = "preview";
    public static final String Rj = "/system/media/";
    public static final String Rk = "preview_";
    public static final String Sj = "/system/media/wallpaper/";
    public static final String Sk = "lockscreen_";
    public static final String Tj = "/system/media/lockscreen/";
    public static final String Tk = "launcher_";
    public static final String Uj = "/system/media/wallpaper/wallpaper_group";
    public static final String Uk = "_v_";
    public static final String Vj = "/system/media/wallpaper/wallpaper_group_flip_outer";
    public static final String Vk = "^(preview|[a-z]{2}_[A-Z]{2})_([0-9a-zA-Z_]+)_([0-9]+)\\.(png|jpg)$";
    public static final String Wj = "/system/media/wallpaper/fold_wallpaper_group";
    public static final String Wk = "%s_%s_";
    public static final String Xj = "/system/media/wallpaper/fold_wallpaper_group/default_sensor_wallpaper_config.json";
    public static final String Xk = "%s_%s_small_";
    public static final String Yj = "/system/media/wallpaper/sysui_editor_wallpaper_group";
    public static final String Yk = "preview";
    public static final String Zj = "/system/media/wallpaper/wallpaper_group/00_CMFdynamic";
    public static final String Zk = "cover";
    public static final String ak = "/system/media/wallpaper/sysui_editor_wallpaper_group/enable_video_depth";
    public static final String al = ".tmpXres";
    public static final String bk = "/system/media/audio/ringtones/";
    public static final String bl = "theme";
    public static final String ck = "/system/media/audio/notifications/";
    public static final String cl = "title";
    public static final String dk = "/system/media/audio/alarms/";
    public static final String dl = "description";
    public static final String ek = "custHolder";
    public static final String el = "author";
    public static final String fk;
    public static final String fl = "designer";
    public static final String gk;
    public static final String gl = "version";
    public static final String hk;
    public static final String hl = "platform";
    public static final String ik;
    public static final String il = ".import";
    public static final String jk;
    public static final int jl = 30;
    public static final String kk;
    public static final int kl = 100;
    public static final String lk;
    public static final String ll = "_&_";
    public static final String mk;
    public static final String ml = "rightsDescription";
    public static final String nk = "/system/media/wallpaper/precust_wallpaper/";
    public static final long nl = 52428800;
    public static final String ok = ".cache/resource/";
    public static final long ol = 52428800;
    public static final String pk = ".temp/";
    public static final int pl = 90;
    public static final String qk = ".data/";
    public static final int ql = 90;
    public static final String rk = "meta/";
    public static final int rl = 90;
    public static final String sk = "content/";
    public static final int sl = 70;
    public static final String tk = "rights/";
    public static final int tl = 100;
    public static final String uk = "preview/";
    public static final String ul = "da39a3ee5e6b4b0d3255bfef95601890afd80709";
    public static final String vk = "download/";
    public static final int vl = 1;
    public static final String wk = "list/";
    public static final float wl = 0.52f;
    public static final String xk = "detail/";
    public static final String xl = "com.android.thememanager.fileprovider";
    public static final String yk = "page/";
    public static final String zk = "version/";
    public static final String zl = "/system/media/wallpaper/ai_wallpaper";

    static {
        String str;
        if (d3.c()) {
            str = "/product/opcust/";
        } else if (TextUtils.isEmpty(f.a("ro.miui.business.version", ""))) {
            str = f.b("ro.miui.has_cust_partition", false) ? "/cust/cust/" : "/data/miui/cust/";
        } else {
            str = "/product/cust/";
        }
        fk = str;
        String str2 = str + ek + RemoteSettings.f78375i;
        gk = str2;
        hk = str2 + b.f40924e;
        ik = str2 + "lockscreen/";
        jk = str2 + "audio/ringtones/";
        kk = str2 + "audio/notifications/";
        lk = str2 + "audio/alarms/";
        mk = d3.c() ? "/product/etc/precust_theme/" : "/system/etc/precust_theme/";
    }
}
