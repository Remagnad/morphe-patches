.class public final Lih/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Landroid/content/Context;

.field public final synthetic j:Landroid/os/ParcelFileDescriptor;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Landroid/net/Uri;

.field public final synthetic m:Lhh/b;


# direct methods
.method public synthetic constructor <init>(Lhh/b;Ljava/lang/Object;Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/net/Uri;I)V
    .locals 0

    iput p7, p0, Lih/d;->e:I

    iput-object p1, p0, Lih/d;->m:Lhh/b;

    iput-object p2, p0, Lih/d;->h:Ljava/lang/Object;

    iput-object p3, p0, Lih/d;->i:Landroid/content/Context;

    iput-object p4, p0, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    iput-object p5, p0, Lih/d;->k:Ljava/lang/String;

    iput-object p6, p0, Lih/d;->l:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lih/d;->e:I

    iget-object v1, p0, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Lih/d;->i:Landroid/content/Context;

    iget-object v3, p0, Lih/d;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v3, Lih/b;

    new-instance v0, Lw6/f;

    const/4 v4, 0x7

    invoke-direct {v0, v4, p0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    invoke-interface {v3, v2, v1, v0}, Lih/b;->backup(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Lih/a;)V

    return-void

    :goto_0
    check-cast v3, Lih/b;

    new-instance v0, Lr6/c;

    const/4 v4, 0x6

    invoke-direct {v0, v4, p0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    invoke-interface {v3, v2, v1, v0}, Lih/b;->restore(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Lih/a;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
