.class public final synthetic Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/OverlayService;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lcom/freebuff/screenagent/ConfirmCard$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/OverlayService;Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iput-object p2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$3:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;->f$3:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    invoke-virtual {v0, v1, v2, v3}, Lcom/freebuff/screenagent/OverlayService;->lambda$requestConfirmation$28$com-freebuff-screenagent-OverlayService(Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    return-void
.end method
