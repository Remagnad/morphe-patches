package com.honeyspace.core.repository;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.os.UserManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.transition.utils.DrawableExKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class o2 implements ShortcutDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6045e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f6046h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f6047i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LauncherApps f6048j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final UserManager f6049k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinkedHashMap f6050l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f6051m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ShortcutInfo f6052n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Job f6053o;

    @Inject
    public o2(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        this.f6045e = context;
        this.f6046h = coroutineScope;
        this.f6047i = "ShortcutDataSourceImpl";
        this.f6048j = (LauncherApps) context.getSystemService(LauncherApps.class);
        this.f6049k = (UserManager) context.getSystemService(UserManager.class);
        this.f6050l = new LinkedHashMap();
        this.f6051m = gi.k.G(new g1.y(22, this));
        this.f6053o = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new m2(this, null), 3, null);
    }

    public static List a(List list) {
        List listR0 = nm.m.R0(list, new k0.i(9));
        if (listR0.size() <= 4) {
            return listR0;
        }
        ArrayList arrayList = new ArrayList(4);
        int size = listR0.size();
        int i6 = 0;
        for (int i10 = 0; i10 < size; i10++) {
            int size2 = arrayList.size();
            if (size2 < 4) {
                arrayList.add(listR0.get(i10));
                if (((ShortcutInfo) listR0.get(i10)).isDynamic()) {
                    i6++;
                }
            } else if (((ShortcutInfo) listR0.get(i10)).isDynamic() && i6 < 2) {
                i6++;
                arrayList.remove(size2 - i6);
                arrayList.add(listR0.get(i10));
            }
        }
        return nm.m.W0(arrayList);
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final void addShortcutInfo(ShortcutInfo shortcutInfo) {
        if (shortcutInfo != null) {
            synchronized (this.f6050l) {
                this.f6050l.put(ShortcutKey.Companion.getShortcutKey(shortcutInfo), shortcutInfo);
            }
        }
    }

    public final void b(LauncherApps.ShortcutQuery shortcutQuery, UserHandle userHandle) {
        try {
            List<ShortcutInfo> shortcuts = this.f6048j.getShortcuts(shortcutQuery, userHandle);
            if (shortcuts != null) {
                for (ShortcutInfo shortcutInfo : shortcuts) {
                    synchronized (this.f6050l) {
                        try {
                            ShortcutKey.Companion companion = ShortcutKey.Companion;
                            gi.k.l(shortcutInfo, ParserConstants.TAG_SHORTCUT);
                            this.f6050l.put(companion.getShortcutKey(shortcutInfo), shortcutInfo);
                            LogTagBuildersKt.info(this, "shortcut updated. " + shortcutInfo);
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            }
        } catch (IllegalStateException unused) {
            LogTagBuildersKt.errorInfo(this, "Failed to query for shortcuts - IllegalStateException : " + userHandle);
        } catch (SecurityException unused2) {
            LogTagBuildersKt.errorInfo(this, "Failed to query for shortcuts - SecurityException : " + userHandle);
        }
    }

    public final void c() {
        if (this.f6053o.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new n2(this, null), 1, null);
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final ShortcutInfo getPendingShortcutInfo() {
        return this.f6052n;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0042  */
    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final Bitmap getShortcutIcon(ShortcutInfo shortcutInfo) {
        Drawable shortcutIconDrawable;
        gi.k.m(shortcutInfo, "shortcutInfo");
        Bitmap bitmapV0 = null;
        try {
            shortcutIconDrawable = this.f6048j.getShortcutIconDrawable(shortcutInfo, IconBaseInfo.INSTANCE.getIconDensity());
            if (shortcutIconDrawable != null) {
                Bitmap bitmap = DrawableExKt.getBitmap(shortcutIconDrawable);
                boolean z2 = false;
                if (bitmap != null && bitmap.getWidth() == 0) {
                    shortcutIconDrawable = null;
                } else {
                    Bitmap bitmap2 = DrawableExKt.getBitmap(shortcutIconDrawable);
                    if (bitmap2 != null && bitmap2.getHeight() == 0) {
                        z2 = true;
                    }
                    if (z2) {
                        shortcutIconDrawable = null;
                    } else {
                        try {
                            shortcutIconDrawable = this.f6045e.getPackageManager().semGetDrawableForIconTray(shortcutIconDrawable, 1);
                        } catch (NoSuchMethodError unused) {
                        }
                    }
                }
            } else {
                shortcutIconDrawable = null;
            }
        } catch (IllegalStateException | SecurityException unused2) {
        }
        if (shortcutIconDrawable != null) {
            IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
            bitmapV0 = k9.a.v0(shortcutIconDrawable, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4);
        }
        return bitmapV0 == null ? ((HoneySystemSource) this.f6051m.getValue()).getIconSource().getDefaultIcon() : bitmapV0;
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final ShortcutInfo getShortcutInfo(ShortcutKey shortcutKey) {
        ShortcutInfo shortcutInfo;
        gi.k.m(shortcutKey, "shortcutKey");
        c();
        synchronized (this.f6050l) {
            shortcutInfo = (ShortcutInfo) this.f6050l.get(shortcutKey);
        }
        return shortcutInfo;
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final List getShortcutList(String str, UserHandle userHandle, int i6, String str2) {
        List listA;
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(str2, ParserConstants.ATTR_CLASS_NAME);
        c();
        synchronized (this.f6050l) {
            LinkedHashMap linkedHashMap = this.f6050l;
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            Iterator it = linkedHashMap.entrySet().iterator();
            while (true) {
                boolean z2 = false;
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry entry = (Map.Entry) it.next();
                if (gi.k.d(((ShortcutKey) entry.getKey()).getComponentName().getPackageName(), str) && gi.k.d(((ShortcutKey) entry.getKey()).getUser(), userHandle)) {
                    ComponentName activity = ((ShortcutInfo) entry.getValue()).getActivity();
                    if (gi.k.d(activity != null ? activity.getClassName() : null, str2)) {
                        z2 = true;
                    }
                }
                if (z2) {
                    linkedHashMap2.put(entry.getKey(), entry.getValue());
                }
            }
            LinkedHashMap linkedHashMap3 = new LinkedHashMap();
            for (Map.Entry entry2 : linkedHashMap2.entrySet()) {
                if (i6 != 2 ? i6 != 9 || (((ShortcutInfo) entry2.getValue()).isEnabled() && ((((ShortcutInfo) entry2.getValue()).isDynamic() || ((ShortcutInfo) entry2.getValue()).isDeclaredInManifest()) && ((ShortcutInfo) entry2.getValue()).getActivity() != null)) : ((ShortcutInfo) entry2.getValue()).isPinned()) {
                    linkedHashMap3.put(entry2.getKey(), entry2.getValue());
                }
            }
            listA = a(nm.m.W0(linkedHashMap3.values()));
        }
        return listA;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6047i;
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final void removeShortcutInfo(UserHandle userHandle) {
        gi.k.m(userHandle, "userHandle");
        c();
        synchronized (this.f6050l) {
            LogTagBuildersKt.info(this, "removeShortcutInfo " + userHandle);
            Set setKeySet = this.f6050l.keySet();
            ArrayList arrayList = new ArrayList();
            for (Object obj : setKeySet) {
                if (gi.k.d(((ShortcutKey) obj).getUser(), userHandle)) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.f6050l.remove((ShortcutKey) it.next());
            }
        }
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final void setPendingShortcutInfo(ShortcutInfo shortcutInfo) {
        this.f6052n = shortcutInfo;
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final void updateShortcutList(String str, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "user");
        c();
        synchronized (this.f6050l) {
            LinkedHashMap linkedHashMap = this.f6050l;
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            for (Map.Entry entry : linkedHashMap.entrySet()) {
                if (gi.k.d(((ShortcutInfo) entry.getValue()).getPackage(), str) && gi.k.d(((ShortcutInfo) entry.getValue()).getUserHandle(), userHandle)) {
                    linkedHashMap2.put(entry.getKey(), entry.getValue());
                }
            }
            Iterator it = linkedHashMap2.keySet().iterator();
            while (it.hasNext()) {
                this.f6050l.remove((ShortcutKey) it.next());
            }
            LauncherApps.ShortcutQuery shortcutQuery = new LauncherApps.ShortcutQuery();
            shortcutQuery.setQueryFlags(11);
            shortcutQuery.setPackage(str);
            b(shortcutQuery, userHandle);
        }
    }

    @Override // com.honeyspace.sdk.source.ShortcutDataSource
    public final void updateShortcutListByUser(UserHandle userHandle) {
        gi.k.m(userHandle, "userHandle");
        c();
        synchronized (this.f6050l) {
            ArrayList arrayList = new ArrayList();
            Set setKeySet = this.f6050l.keySet();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : setKeySet) {
                if (gi.k.d(((ShortcutKey) obj).getUser(), userHandle)) {
                    arrayList2.add(obj);
                }
            }
            arrayList.addAll(arrayList2);
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.f6050l.remove((ShortcutKey) it.next());
            }
            LauncherApps.ShortcutQuery shortcutQuery = new LauncherApps.ShortcutQuery();
            shortcutQuery.setQueryFlags(11);
            b(shortcutQuery, userHandle);
        }
    }
}
