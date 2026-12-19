package com.honeyspace.ui.common.dialog;

import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DeletePageDialog$deleteButtonTextColor$2 extends k implements um.a {
    final /* synthetic */ DeletePageDialog this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeletePageDialog$deleteButtonTextColor$2(DeletePageDialog deletePageDialog) {
        super(0);
        this.this$0 = deletePageDialog;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        return Integer.valueOf(this.this$0.getResources().getColor(R.color.dialog_functional_confirm_text_color));
    }
}
