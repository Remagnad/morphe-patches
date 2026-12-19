package ca;

import androidx.preference.SwitchPreferenceCompat;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public SwitchPreferenceCompat f4286e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f4287h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CategoryPreferenceFragment f4288i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4289j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(CategoryPreferenceFragment categoryPreferenceFragment, Continuation continuation) {
        super(continuation);
        this.f4288i = categoryPreferenceFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4287h = obj;
        this.f4289j |= Integer.MIN_VALUE;
        return CategoryPreferenceFragment.q(this.f4288i, null, null, this);
    }
}
