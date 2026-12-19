package y8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.utils.DisplayHelper;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public a(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, DisplayHelper displayHelper) {
        super(honeyGeneratedComponentManager, displayHelper.requireClassicDexDisplayId());
        k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        k.m(displayHelper, "displayHelper");
    }
}
