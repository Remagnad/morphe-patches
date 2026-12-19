package ca;

import android.content.ComponentName;
import android.content.pm.PackageManager;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import f9.c1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CategoryPreferenceFragment f4290e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c1 f4291h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PackageManager f4292i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ComponentName f4293j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f4294k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ CategoryPreferenceFragment f4295l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4296m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(CategoryPreferenceFragment categoryPreferenceFragment, Continuation continuation) {
        super(continuation);
        this.f4295l = categoryPreferenceFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4294k = obj;
        this.f4296m |= Integer.MIN_VALUE;
        int i6 = CategoryPreferenceFragment.G;
        return this.f4295l.r(null, this);
    }
}
