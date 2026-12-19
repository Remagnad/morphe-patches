.class public final Lf9/n;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# static fields
.field public static final h:Lf9/n;

.field public static final i:Lf9/n;

.field public static final j:Lf9/n;

.field public static final k:Lf9/n;

.field public static final l:Lf9/n;

.field public static final m:Lf9/n;


# instance fields
.field public final synthetic e:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lf9/n;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->h:Lf9/n;

    new-instance v0, Lf9/n;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->i:Lf9/n;

    new-instance v0, Lf9/n;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->j:Lf9/n;

    new-instance v0, Lf9/n;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->k:Lf9/n;

    new-instance v0, Lf9/n;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->l:Lf9/n;

    new-instance v0, Lf9/n;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lf9/n;-><init>(I)V

    sput-object v0, Lf9/n;->m:Lf9/n;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lf9/n;->e:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 2

    iget p0, p0, Lf9/n;->e:I

    const-string v0, "ro.csc.country_code"

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p0, "ro.product.name"

    .line 7
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "get(\"ro.product.name\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gta7lite"

    invoke-static {p0, v0, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 8
    :pswitch_1
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Korea"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_2
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "India"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_3
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "China"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    const-string p0, "ro.csc.countryiso_code"

    .line 11
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "US"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lf9/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lf9/n;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lf9/n;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lf9/n;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lf9/n;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_4
    invoke-virtual {p0}, Lf9/n;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 6
    :goto_0
    invoke-static {}, Landroid/app/SemActivityTaskManager;->getInstance()Landroid/app/SemActivityTaskManager;

    move-result-object p0

    const-string v0, "getInstance()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
