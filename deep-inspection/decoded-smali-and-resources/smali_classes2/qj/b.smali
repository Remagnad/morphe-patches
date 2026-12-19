.class public final synthetic Lqj/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V
    .locals 0

    iput p2, p0, Lqj/b;->e:I

    iput-object p1, p0, Lqj/b;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget p1, p0, Lqj/b;->e:I

    iget-object p0, p0, Lqj/b;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->v:Landroid/app/AlertDialog;

    return-void

    :goto_0
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
