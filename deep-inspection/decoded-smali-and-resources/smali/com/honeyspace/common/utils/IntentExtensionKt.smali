.class public final Lcom/honeyspace/common/utils/IntentExtensionKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.samsung.android.intent.extra.DRAG_AND_DROP_REQUESTER"

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method
