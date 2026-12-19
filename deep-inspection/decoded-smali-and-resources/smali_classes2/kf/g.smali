.class public abstract Lkf/g;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroidx/appcompat/widget/SwitchCompat;

.field public final h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

.field public i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroidx/appcompat/widget/SwitchCompat;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    iput-object p4, p0, Lkf/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
