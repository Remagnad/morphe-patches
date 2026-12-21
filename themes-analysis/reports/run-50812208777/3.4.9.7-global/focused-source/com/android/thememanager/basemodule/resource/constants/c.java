package com.android.thememanager.basemodule.resource.constants;

import android.text.TextUtils;
import com.android.thememanager.basemodule.utils.e4;
import miui.app.constants.ResourceBrowserConstants;
import miuix.os.g;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public interface c extends ResourceBrowserConstants {
    public static final String Au = "/system/media/wallpaper/fold_wallpaper_group/default_sensor_wallpaper_config.json";
    public static final String Av = "%s_%s_";
    public static final String Bu = "/system/media/wallpaper/sysui_editor_wallpaper_group";
    public static final String Bv = "%s_%s_small_";
    public static final String Cu = "/system/media/wallpaper/wallpaper_group/00_CMFdynamic";
    public static final String Cv = "preview";
    public static final String Du = "/system/media/wallpaper/sysui_editor_wallpaper_group/enable_video_depth";
    public static final String Dv = "cover";
    public static final String Eu = "/system/media/audio/ringtones/";
    public static final String Ev = ".tmpXres";
    public static final String Fu = "/system/media/audio/notifications/";
    public static final String Fv = "preview_lockscreen_";
    public static final String Gu = "/system/media/audio/alarms/";
    public static final String Gv = "theme";
    public static final String Hu = "custHolder";
    public static final String Hv = "title";
    public static final String Iu;
    public static final String Iv = "description";
    public static final String Ju;
    public static final String Jv = "author";
    public static final String Ku;
    public static final String Kv = "designer";
    public static final String Lu;
    public static final String Lv = "version";
    public static final String Mu;
    public static final String Mv = "platform";
    public static final String Nu;
    public static final String Nv = ".import";
    public static final String Ou;
    public static final int Ov = 30;
    public static final String Pu;
    public static final int Pv = 100;
    public static final String Qu = "/system/media/wallpaper/precust_wallpaper/";
    public static final String Qv = "_&_";
    public static final String Ru = ".cache/resource/";
    public static final String Rv = "rightsDescription";
    public static final String Su = ".temp/";
    public static final long Sv = 52428800;
    public static final String Tu = ".data/";
    public static final long Tv = 52428800;
    public static final String Uu = "meta/";
    public static final int Uv = 90;
    public static final String Vu = "content/";
    public static final int Vv = 90;
    public static final String Wu = "rights/";
    public static final int Wv = 90;
    public static final String Xu = "preview/";
    public static final int Xv = 70;
    public static final String Yu = "download/";
    public static final int Yv = 100;
    public static final String Zu = "list/";
    public static final String Zv = "da39a3ee5e6b4b0d3255bfef95601890afd80709";
    public static final String av = "detail/";
    public static final int aw = 1;
    public static final String bv = "page/";
    public static final float bw = 0.52f;
    public static final String cv = "version/";
    public static final String cw = "com.android.thememanager.fileprovider";
    public static final String dv = "hint/";
    public static final String dw = "/system/media/wallpaper/ai_wallpaper";
    public static final String ev = "thumbnail/";
    public static final String fv = "preview/";
    public static final String fw = "/system/media/wallpaper/ai_wallpaper/wallpaper_config.json";
    public static final String gv = "recommend/";
    public static final String hv = "version";
    public static final String jv = ".mra";
    public static final String kv = ".mrm";
    public static final String lv = ".mrc";
    public static final String mv = ".zip";
    public static final String nv = ".jpg";
    public static final String ov = ".mp3";
    public static final String pv = ".mp4";
    public static final String qv = ".zip";
    public static final String rv = ".mrf";
    public static final String su = "/system/media/";
    public static final String sv = ".mtz";
    public static final String tu = "/system/media/wallpaper/";
    public static final String tv = "description.xml";
    public static final String uu = "/system/media/lockscreen/";
    public static final String uv = "preview";
    public static final String vv = "preview_";
    public static final String wu = "/system/media/wallpaper/wallpaper_group";
    public static final String wv = "lockscreen_";
    public static final String xu = "/system/media/wallpaper/wallpaper_group_flip_outer";
    public static final String xv = "launcher_";
    public static final String yu = "/system/media/wallpaper/fold_wallpaper_group";
    public static final String yv = "_v_";
    public static final String zu = "/system/media/rearscreen/wallpaper";
    public static final String zv = "^(preview|[a-z]{2}_[A-Z]{2})_([0-9a-zA-Z_]+)_([0-9]+)\\.(png|jpg)$";

    static {
        String str;
        if (e4.c()) {
            str = "/product/opcust/";
        } else if (TextUtils.isEmpty(g.a("ro.miui.business.version", ""))) {
            str = g.b("ro.miui.has_cust_partition", false) ? "/cust/cust/" : "/data/miui/cust/";
        } else {
            str = "/product/cust/";
        }
        Iu = str;
        String str2 = str + Hu + com.google.firebase.sessions.settings.c.f109305i;
        Ju = str2;
        Ku = str2 + b.f59314f;
        Lu = str2 + "lockscreen/";
        Mu = str2 + "audio/ringtones/";
        Nu = str2 + "audio/notifications/";
        Ou = str2 + "audio/alarms/";
        Pu = e4.c() ? "/product/etc/precust_theme/" : "/system/etc/precust_theme/";
    }
}
