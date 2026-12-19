package uf;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.ui.common.preference.BasePreferenceDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends BasePreferenceDataSource {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public c(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        super(context, "com.sec.android.app.launcher.dex.prefs", coroutineScope, HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME);
        k.m(context, "context");
        k.m(coroutineScope, "scope");
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public final Object migrate(Continuation continuation) {
        return n.f17980a;
    }
}
