.class public abstract Llc/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;

.field public final i:Landroid/view/View;

.field public final j:Landroid/widget/TextView;

.field public final k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

.field public final l:Llc/c;

.field public m:Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;Landroid/view/View;Landroid/widget/TextView;Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;Llc/c;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Llc/a;->e:Landroid/view/View;

    iput-object p4, p0, Llc/a;->h:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;

    iput-object p5, p0, Llc/a;->i:Landroid/view/View;

    iput-object p6, p0, Llc/a;->j:Landroid/widget/TextView;

    iput-object p7, p0, Llc/a;->k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

    iput-object p8, p0, Llc/a;->l:Llc/c;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;)V
.end method
