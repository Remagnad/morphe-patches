.class public final synthetic Lxd/g1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final synthetic a:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

.field public final synthetic b:F


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxd/g1;->a:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    iput p2, p0, Lxd/g1;->b:F

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 0

    iget p1, p0, Lxd/g1;->b:F

    mul-float/2addr p1, p2

    iget-object p0, p0, Lxd/g1;->a:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
