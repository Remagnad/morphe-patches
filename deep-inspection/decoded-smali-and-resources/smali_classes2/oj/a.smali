.class public final synthetic Loj/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Loj/b;


# direct methods
.method public synthetic constructor <init>(Loj/b;I)V
    .locals 0

    iput p2, p0, Loj/a;->e:I

    iput-object p1, p0, Loj/a;->h:Loj/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    iget p1, p0, Loj/a;->e:I

    iget-object p0, p0, Loj/a;->h:Loj/b;

    const-string v0, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Loj/b;->p:Landroid/widget/Switch;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Loj/b;->a(Landroid/widget/Switch;Z)V

    sget-object p1, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p0, p0, Loj/b;->h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    return-void

    :goto_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Loj/b;->o:Landroid/widget/Switch;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Loj/b;->a(Landroid/widget/Switch;Z)V

    sget-object p1, Lki/a;->h:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p0, p0, Loj/b;->h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
