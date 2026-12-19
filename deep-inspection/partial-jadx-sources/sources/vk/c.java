package vk;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f24575a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f24576b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f24577c;

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("id=");
        sb2.append(String.format(Locale.getDefault(), "%2d", Integer.valueOf(this.f24575a)));
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss", Locale.getDefault());
        sb2.append(", timestamp=");
        sb2.append(simpleDateFormat.format(new Date(this.f24577c)));
        sb2.append(", name=");
        sb2.append(this.f24576b);
        return sb2.toString();
    }
}
