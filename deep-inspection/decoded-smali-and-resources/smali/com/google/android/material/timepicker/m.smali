.class public final Lcom/google/android/material/timepicker/m;
.super Lcom/google/android/material/timepicker/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final synthetic i:Lcom/google/android/material/timepicker/n;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/timepicker/n;Landroid/content/Context;II)V
    .locals 0

    iput p4, p0, Lcom/google/android/material/timepicker/m;->h:I

    iput-object p1, p0, Lcom/google/android/material/timepicker/m;->i:Lcom/google/android/material/timepicker/n;

    invoke-direct {p0, p2, p3}, Lcom/google/android/material/timepicker/a;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V
    .locals 4

    iget v0, p0, Lcom/google/android/material/timepicker/m;->h:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/material/timepicker/m;->i:Lcom/google/android/material/timepicker/n;

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-super {p0, p1, p2}, Lcom/google/android/material/timepicker/a;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    iget-object v0, v2, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {v0}, Lcom/google/android/material/timepicker/l;->b()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const v0, 0x7f130148

    invoke-virtual {p0, v0, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    return-void

    :goto_0
    invoke-super {p0, p1, p2}, Lcom/google/android/material/timepicker/a;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    iget-object v0, v2, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget v0, v0, Lcom/google/android/material/timepicker/l;->k:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const v0, 0x7f13014a

    invoke-virtual {p0, v0, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
