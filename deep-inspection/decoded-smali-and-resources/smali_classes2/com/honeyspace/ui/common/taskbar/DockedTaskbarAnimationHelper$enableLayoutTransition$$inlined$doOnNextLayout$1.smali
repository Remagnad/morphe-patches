.class public final Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper$enableLayoutTransition$$inlined$doOnNextLayout$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->enableLayoutTransition()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper$enableLayoutTransition$$inlined$doOnNextLayout$1;->this$0:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper$enableLayoutTransition$$inlined$doOnNextLayout$1;->this$0:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->disableLayoutTransition()V

    return-void
.end method
