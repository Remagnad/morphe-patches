.class public Lcom/samsung/android/honeyboard/support/category/CategoryKeyboardImageButton;
.super Lcom/samsung/android/honeyboard/support/category/CategoryImageButton;
.source "SourceFile"


# instance fields
.field public e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/samsung/android/honeyboard/support/category/CategoryImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/samsung/android/honeyboard/support/category/CategoryKeyboardImageButton;->e:I

    return-void
.end method


# virtual methods
.method public final setMode(I)V
    .locals 1

    iget v0, p0, Lcom/samsung/android/honeyboard/support/category/CategoryKeyboardImageButton;->e:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/samsung/android/honeyboard/support/category/CategoryKeyboardImageButton;->e:I

    :cond_0
    return-void
.end method
