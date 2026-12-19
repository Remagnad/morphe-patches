.class public final Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;
.super Lcom/samsung/android/honeyboard/support/category/CategoryImageButton;
.source "SourceFile"


# instance fields
.field public final e:Lfe/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/samsung/android/honeyboard/support/category/CategoryImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p1, Lfe/g;

    invoke-direct {p1, p0}, Lfe/g;-><init>(Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;)V

    iput-object p1, p0, Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;->e:Lfe/g;

    return-void
.end method

.method public static final a(Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;Z)V
    .locals 3

    iget-object p0, p0, Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;->e:Lfe/g;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lfe/g;->k()V

    iget-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Runnable;

    const/16 v0, 0x190

    int-to-long v0, v0

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lfe/g;->k()V

    iget-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p0, 0x14

    int-to-long v1, p0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method
