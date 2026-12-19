.class public final Ldn/i;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# static fields
.field public static final h:Ldn/i;

.field public static final i:Ldn/i;

.field public static final j:Ldn/i;

.field public static final k:Ldn/i;


# instance fields
.field public final synthetic e:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Ldn/i;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldn/i;-><init>(I)V

    sput-object v0, Ldn/i;->h:Ldn/i;

    new-instance v0, Ldn/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ldn/i;-><init>(I)V

    sput-object v0, Ldn/i;->i:Ldn/i;

    new-instance v0, Ldn/i;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ldn/i;-><init>(I)V

    sput-object v0, Ldn/i;->j:Ldn/i;

    new-instance v0, Ldn/i;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ldn/i;-><init>(I)V

    sput-object v0, Ldn/i;->k:Ldn/i;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Ldn/i;->e:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lhn/a;)V
    .locals 1

    iget p0, p0, Ldn/i;->e:I

    const-string v0, "$receiver"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lpf/a1;->l:Lpf/a1;

    new-instance v0, Ljn/v0;

    invoke-direct {v0, p0}, Ljn/v0;-><init>(Lpf/a1;)V

    const-string p0, "JsonPrimitive"

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    sget-object p0, Lpf/a1;->m:Lpf/a1;

    new-instance v0, Ljn/v0;

    invoke-direct {v0, p0}, Ljn/v0;-><init>(Lpf/a1;)V

    const-string p0, "JsonNull"

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    sget-object p0, Lpf/a1;->n:Lpf/a1;

    new-instance v0, Ljn/v0;

    invoke-direct {v0, p0}, Ljn/v0;-><init>(Lpf/a1;)V

    const-string p0, "JsonLiteral"

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    sget-object p0, Lpf/a1;->o:Lpf/a1;

    new-instance v0, Ljn/v0;

    invoke-direct {v0, p0}, Ljn/v0;-><init>(Lpf/a1;)V

    const-string p0, "JsonObject"

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    sget-object p0, Lpf/a1;->p:Lpf/a1;

    new-instance v0, Ljn/v0;

    invoke-direct {v0, p0}, Ljn/v0;-><init>(Lpf/a1;)V

    const-string p0, "JsonArray"

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ldn/i;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ldn/i;->a(Lhn/a;)V

    return-object v0

    :pswitch_1
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ldn/i;->a(Lhn/a;)V

    return-object v0

    :pswitch_2
    check-cast p1, Ljava/lang/String;

    const-string p0, "line"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :goto_0
    check-cast p1, Ljava/util/Map$Entry;

    const-string p0, "<name for destructuring parameter 0>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkn/j;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, p0}, Lln/o;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    const/16 p0, 0x3a

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StringBuilder().apply(builderAction).toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
