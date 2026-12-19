package q0;

import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ColorStateList f20472a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Configuration f20473b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f20474c;

    public l(ColorStateList colorStateList, Configuration configuration, Resources.Theme theme) {
        this.f20472a = colorStateList;
        this.f20473b = new Configuration(configuration);
        this.f20474c = theme == null ? 0 : theme.hashCode();
    }
}
