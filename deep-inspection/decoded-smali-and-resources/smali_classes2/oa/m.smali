.class public abstract Loa/m;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public final e:Landroid/widget/TextView;

.field public final h:Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

.field public i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

.field public j:Lpa/a;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/m;->e:Landroid/widget/TextView;

    iput-object p4, p0, Loa/m;->h:Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    return-void
.end method


# virtual methods
.method public abstract c(Lpa/a;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
.end method
