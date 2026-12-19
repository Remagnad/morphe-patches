package wb;

import android.content.Context;
import com.honeyspace.common.log.SALogging;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25000a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SALogging f25001b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public um.c f25002c;

    @Inject
    public d(Context context, SALogging sALogging) {
        k.m(context, "context");
        k.m(sALogging, "saLogging");
        this.f25000a = context;
        this.f25001b = sALogging;
    }
}
