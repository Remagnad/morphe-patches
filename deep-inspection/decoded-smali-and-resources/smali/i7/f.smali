.class public final Li7/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li7/d;


# instance fields
.field public final a:Lcom/google/android/setupcompat/internal/TemplateLayout;

.field public final b:Landroid/view/Window;

.field public final c:Z

.field public final d:Z


# direct methods
.method public constructor <init>(Lcom/google/android/setupdesign/GlifLayout;Landroid/view/Window;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/f;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    iput-object p2, p0, Li7/f;->b:Landroid/view/Window;

    invoke-virtual {p1}, Le7/e;->i()Z

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    iput-boolean p2, p0, Li7/f;->c:Z

    invoke-virtual {p1}, Le7/e;->j()Z

    move-result p1

    if-eqz p1, :cond_1

    move v0, v1

    :cond_1
    iput-boolean v0, p0, Li7/f;->d:Z

    return-void
.end method
