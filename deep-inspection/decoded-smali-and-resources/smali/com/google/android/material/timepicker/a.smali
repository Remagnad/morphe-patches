.class public abstract Lcom/google/android/material/timepicker/a;
.super Ly0/c;
.source "SourceFile"


# instance fields
.field public final e:Lz0/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    invoke-direct {p0}, Ly0/c;-><init>()V

    new-instance v0, Lz0/f;

    const/16 v1, 0x10

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lz0/f;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/google/android/material/timepicker/a;->e:Lz0/f;

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V
    .locals 0

    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    iget-object p0, p0, Lcom/google/android/material/timepicker/a;->e:Lz0/f;

    invoke-virtual {p2, p0}, Lz0/g;->b(Lz0/f;)V

    return-void
.end method
