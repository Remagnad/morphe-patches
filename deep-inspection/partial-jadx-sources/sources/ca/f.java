package ca;

import androidx.preference.SwitchPreferenceCompat;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import f9.c1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CategoryPreferenceFragment f4310e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public SwitchPreferenceCompat f4311h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c1 f4312i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public SwitchPreferenceCompat f4313j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f4314k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ CategoryPreferenceFragment f4315l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4316m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(CategoryPreferenceFragment categoryPreferenceFragment, Continuation continuation) {
        super(continuation);
        this.f4315l = categoryPreferenceFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4314k = obj;
        this.f4316m |= Integer.MIN_VALUE;
        int i6 = CategoryPreferenceFragment.G;
        return this.f4315l.w(null, null, this);
    }
}
