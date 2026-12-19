package hf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.common.widget.WidgetConstant;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13668h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f13669i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ l(WidgetListViewModel widgetListViewModel, String str, int i6) {
        super(1);
        this.f13667e = i6;
        this.f13668h = widgetListViewModel;
        this.f13669i = str;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f13667e;
        String str = this.f13669i;
        WidgetListViewModel widgetListViewModel = this.f13668h;
        switch (i6) {
            case 0:
                WidgetData widgetData = (WidgetData) obj;
                gi.k.m(widgetData, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME);
                CharSequence label = widgetData.getLabel();
                widgetListViewModel.getClass();
                return Boolean.valueOf(!WidgetListViewModel.a(label, str));
            default:
                ShortcutData shortcutData = (ShortcutData) obj;
                gi.k.m(shortcutData, ParserConstants.TAG_SHORTCUT);
                CharSequence label2 = shortcutData.getLabel();
                widgetListViewModel.getClass();
                return Boolean.valueOf(!WidgetListViewModel.a(label2, str));
        }
    }
}
