Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734033;
	b=0YiRS5SmD6j8AFN5nBUc+gryEJ/MFSYtZMJ1zrSPmWd5QJ6Ak1IYCdT7vQ8Y3pmoIkO/
	 VxETXVl8uro91APEwJ6JEH2j4XsNbP67VpyO6681OipWvkG2ia1lAOE3WM/PTIgzwbRlG
	 L/Yo+6jL2Xi79OB+FTgonNd3TgO3SyqDJT2Wlcrm0WlMkfi64qhB1XKEIfbUY7kdOLQJc
	 a/0A12GtM0UAOgulF4ROrK6R6Lbdkw+IL66bz8A+1wSrIgi53jGfEQIZ887vkSyaVqvg0
	 nZpvOtBhkWB1ZkqyjIdrbS9WEUsbe3xa3EIyep1xDGpGeayfCab6qIgnpufhOnzH8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lXBtC9LRaOCpbGREPLM24B+nkd+GQLRYDlLsNokvFHs=;
	b=tTmuN8R6ZECYi4gwiWl6lK40RnIgr0jRRUxx/ADsS2tIbV8Ss2tBfhD37C6Tlgor84m1
	 U3FZM9Do7Tx8UOa4/05QIVY0rWMKdvMyAsJ5Yk7Ot9Yl4IpgtfQGuo/hVAbLWCea73CxT
	 2cJVZ6ZU5BtG3/SLQkg80Wbq73WgCh1qcRiEKbyZb6P+vbxAAAYPDDlQMQ2tadCSQht/e
	 Baoz3BjNDNnP4gVRCDr034bRZAam3thYkj3V7bbbK8WrJESRgQU9gwZZINVMiN+8r5UsZ
	 J1ZmL2GdWaqyUueFlN1mm0yeqXdQheAiAswiVQh31//VZU5HGENpPTbMf0kOw56rLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcVWCOCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766EB606A33A;
	Tue,  8 Dec 2026 12:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcVWCOCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C841F00A04;
	Tue,  8 Dec 2026 12:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734032;
	bh=lXBtC9LRaOCpbGREPLM24B+nkd+GQLRYDlLsNokvFHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OcVWCOCbCE5iaVD5cdLv1pu5wJRGS1P2K/SfA8tVZf+lJPtebnJuguKHuDHNmSNr5
	 Wi/+OeQ1/mmyXOTC9B9myc6cK2e4T3rLYqeFc86U5Czy1p4cNsiWMHQmvA2VfZf+h+
	 B6chrQMo2efM46zY8ufGJ9Q0C+2iG+I0wpXliqaNPsB0KtDZU002Eo8W3cdEgzeO57
	 eZS0AmcAyEOUwFhmvY3yc7+1P0ggiUF4ZZKUD/uYB4fRe6Gt/9fp5khQwIezt0OFpk
	 ekmRy7irxIbjYR9FA8WGRqY1ubsWRBCYW7vOfmJmjVVLLC2NrGLsqftEU5QksT68RK
	 dypF+zy9HSzqg==
Message-ID: <sashiko-outbox-256515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/16] net: ipa: add hw config describing IPA v2.x
 hardware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-14-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-14-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:47:10 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] net: ipa: missing QCOM_BAM_DMA dependency causes bam_dma_poll()
  link failure
- [High] net: ipa: bam_trans_commit() leaks transaction and TREs on
  prep/submit error
- [High] net: ipa: v2.x early return skips enabling IPA_IRQ_TX_SUSPEND
- [High] net: ipa: lockless AP_COMMAND_TX race between QMI and SSR on
  IPA v2.x
- [High] net: ipa: missing QRTR sender check in
  ipa_server_install_filter_rule()
- [High] net: ipa: QMI_DATA_LEN fields declared as u8 cause 4-byte
  out-of-field access
- [High] net: ipa: v2.x STATE_AGGR_ACTIVE and AGGR_FORCE_CLOSE collide
  with ENDP regs
- [Medium] net: ipa: bam_rx_result_callback() exposes unzeroed RX buffer
  on DMA error
- [Medium] net: ipa: v2.x ipa_hardware_config() skips COUNTER_CFG setup
- [Medium] net: ipa: leak of system_window_page and IOMMU map in
  ipa_mem_init()
- [Medium] net: ipa: dma_free_coherent() size mismatch in
  ipa_table_exit() on IPA v2.x
- [Medium] net: ipa: DMA leak and wrong return in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: uc_loaded/uc_powered race and PM ref leak in
  ipa_uc_check_ready()
- [Medium] net: ipa: v2.x modem RX status_enable forces copy and
  high-order GFP_ATOMIC
- [Medium] net: ipa: v2.x AP_MODEM_TX routes TX status elements to
  AP_LAN_RX
- [Medium] net: ipa: ipa_remove() stops modem before quiescing uC IRQ
  and QMI
- [Low] net: ipa: empty commit message omits behavioral and sysfs
  changes
- [Low] net: ipa: missing sysfs ABI docs for MAP offload and 2.6L
  version strings
- [Low] net: ipa: v2.x DT binding omits dmas/dma-names and follows
  driver patch
--

commit 80c4603a0b667fdfe9b8305cab095886a1abed58
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add hw config describing IPA v2.x hardware
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
This isn't a bug, but the commit message has no body and the subject only
mentions adding hardware configuration data.  The patch also enables
IPA_DCMP_FAST_CLK_EN in COMP_CFG, adds ipa_v2_pipe_count_check(), registers
qcom,msm8996-ipa and qcom,msm8953-ipa in ipa_match[], extends the
IPA_VERSION_3_0 TX_SUSPEND checks in ipa_interrupt.c, and changes sysfs
version and offload reporting.  Adding a changelog describing these changes
and why they are needed would help reviewers and git history.

> diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
> index 4e64dd9170f92..310d9a2ee7e9a 100644
> --- a/drivers/net/ipa/Makefile
> +++ b/drivers/net/ipa/Makefile
> @@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=3D	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 =
4.11 5.0 5.5
>  # Some IPA versions can reuse another set of GSI register definitions.
>  GSI_REG_VERSIONS	:=3D	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
> =20
> -IPA_DATA_VERSIONS	:=3D	2.5 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
> +IPA_DATA_VERSIONS	:=3D	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5=
.5

[Severity: High]
Does building QCOM_IPA without QCOM_BAM_DMA fail to link on bam_dma_poll()?

drivers/net/ipa/Makefile unconditionally links bam.o into ipa.o, and
bam_poll_work() in drivers/net/ipa/bam.c calls bam_dma_poll().  However,
include/linux/dma/qcom_bam_dma.h provides no stub when CONFIG_QCOM_BAM_DMA
is disabled, and drivers/net/ipa/Kconfig does not depend on or select
QCOM_BAM_DMA, so CONFIG_QCOM_IPA=3Dy/m with CONFIG_QCOM_BAM_DMA=3Dn (or
QCOM_IPA=3Dy with QCOM_BAM_DMA=3Dm) fails to link.  Either add a Kconfig
dependency/select on QCOM_BAM_DMA or provide a stub when it is disabled.

> diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/=
ipa_data-v2.5.c
> new file mode 100644
> index 0000000000000..a57851b2e6b35
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.5.c

[ ... ]

> +	[IPA_ENDPOINT_AP_LAN_RX] =3D {

[ ... ]

> +		.endpoint	=3D {
> +			.config	=3D {
> +				.aggregation	=3D true,
> +				.status_enable	=3D true,
> +				.rx =3D {
> +					.buffer_size	=3D 8192,
> +					.pad_align	=3D ilog2(sizeof(u32)),
> +					.aggr_time_limit =3D 500,
> +				},
> +			},
> +		},
> +	},

[Severity: High]
With aggregation enabled on IPA_ENDPOINT_AP_LAN_RX (here and identically in
ipa_data-v2.6L.c), does runtime suspend read and corrupt unrelated endpoint
registers through STATE_AGGR_ACTIVE and AGGR_FORCE_CLOSE?

In drivers/net/ipa/reg/ipa_reg-v2.5.c and ipa_reg-v2.6L.c, STATE_AGGR_ACTIVE
is at 0x010c (matching ENDP_INIT_CFG[19] =3D 0x0c0 + 19 * 4) and
AGGR_FORCE_CLOSE is at 0x01ec (matching ENDP_INIT_HDR_EXT[11] =3D 0x1c0 +
11 * 4), which look like IPA v3.1 offsets.  On runtime suspend,
ipa_endpoint_suspend_aggr() reads 0x010c instead of checking aggregation
state, and whenever bit 2 is set it writes BIT(2) to 0x01ec, corrupting
pipe 11's header extension configuration instead of force-closing AP_LAN_RX.

> +	[IPA_ENDPOINT_AP_MODEM_TX] =3D {

[ ... ]

> +				.status_enable	=3D true,
> +				.tx =3D {
> +					.status_endpoint =3D
> +						IPA_ENDPOINT_AP_LAN_RX,
> +				},

[Severity: Medium]
Should status_endpoint here (and in ipa_data-v2.6L.c) be
IPA_ENDPOINT_MODEM_AP_RX, or should status_enable be false?

Routing AP_MODEM_TX status elements to IPA_ENDPOINT_AP_LAN_RX makes the
hardware DMA a 32-byte status element back to AP_LAN_RX for every uplink
packet, even though IPA_ENDPOINT_MODEM_AP_RX is defined and unused.
Because those packets target MODEM_LAN_RX (endpoint 8),
ipa_endpoint_status_skip() drops every one of them on AP_LAN_RX (endpoint 2=
),
wasting BAM DMA bandwidth, CPU time, and 8 KB RX page allocations on the
uplink path.

> +	[IPA_ENDPOINT_AP_MODEM_RX] =3D {

[ ... ]

> +				.aggregation	=3D false,
> +				/* Parse the packet statuses the IPA prepends
> +				 * on this endpoint.  This is also what lets
> +				 * the tag-process status packets (IPA_COOKIE)
> +				 * be recognized instead of being delivered as
> +				 * 4-byte data frames.
> +				 */
> +				.status_enable	=3D true,
> +				.rx =3D {
> +					/* Large enough for the modem's maximum
> +					 * aggregate (63 * 512 bytes).
> +					 */
> +					.buffer_size	=3D 32768,
> +				},

[Severity: Medium]
Does enabling status_enable with a 32 KB buffer on IPA_ENDPOINT_AP_MODEM_RX
(here and in ipa_data-v2.6L.c) force every downlink aggregate off zero-copy
and into high-order GFP_ATOMIC allocations?

In ipa_endpoint_trans_complete(), any endpoint with status_enable goes
through ipa_endpoint_status_parse() -> ipa_endpoint_skb_copy(), which calls
__dev_alloc_skb(len, GFP_ATOMIC) (order-3 or order-4 for 32 KB QMAP
aggregates) and memcpy()s the entire payload before freeing the DMA page.
It also adds the freed DMA page's unused space to skb->truesize.  Since
aggregation is disabled, using build_skb() on the existing DMA page after
stripping the status header would avoid the copy, atomic allocation failures
under fragmentation, and truesize inflation.

[ ... ]

> +	{
> +		.id		=3D IPA_MEM_V4_FILTER,
> +		.offset		=3D 0x0288,
> +		.size		=3D 0x0058,
> +		.canary_count	=3D 2,
> +	},

[ ... ]

> +	{
> +		.id		=3D IPA_MEM_V4_ROUTE,
> +		.offset		=3D 0x0348,
> +		.size		=3D 0x003c,
> +		.canary_count	=3D 2,
> +	},

[Severity: Medium]
Does having filter_count (21) larger than route_count (15) here (and in
ipa_data-v2.6L.c) trigger a dma_free_coherent() size mismatch in
ipa_table_exit()?

ipa_table_init() allocates with count =3D max_t(u32, ipa->filter_count,
ipa->route_count) (92 bytes), whereas ipa_table_exit() computes
count =3D max_t(u32, 1 + ipa->filter_count, ipa->route_count) and frees
96 bytes.  Existing v3.1+ configs had filter_count < route_count so the
extra 1 + was masked, but on v2.5 and v2.6L teardown or probe unwind will
violate the DMA API contract and warn under CONFIG_DMA_API_DEBUG.

> diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interr=
upt.c
> index 7a2d94367ec6d..6da27f888c0bb 100644
> --- a/drivers/net/ipa/ipa_interrupt.c
> +++ b/drivers/net/ipa/ipa_interrupt.c

[ ... ]

> @@ -215,8 +215,8 @@ static void ipa_interrupt_suspend_control(struct ipa_=
interrupt *interrupt,
> =20
>  	WARN_ON(!test_bit(endpoint_id, ipa->available));
> =20
> -	/* IPA version 3.0 does not support TX_SUSPEND interrupt control */
> -	if (ipa->version =3D=3D IPA_VERSION_3_0)
> +	/* IPA version <=3D3.0 does not support TX_SUSPEND interrupt control */
> +	if (ipa->version <=3D IPA_VERSION_3_0)
>  		return;

[Severity: High]
Does returning early here leave IPA_IRQ_TX_SUSPEND permanently masked on
IPA v2.5 and v2.6L?

ipa_interrupt_suspend_control() is the only place that calls
ipa_interrupt_enable(ipa, IPA_IRQ_TX_SUSPEND).  During runtime suspend,
ipa_endpoint_program_suspend() puts AP RX endpoints into hardware suspend
mode and relies on IPA_IRQ_TX_SUSPEND to wake the AP when downlink data
arrives; with the top-level interrupt never enabled, downlink packets stall
after autosuspend until an unrelated uplink event resumes IPA.  Only the
per-endpoint IRQ_SUSPEND_EN register update should be skipped for version
<=3D 3.0.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 5cee1b2bf4d4a..9b02d70ff2a3f 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -517,8 +519,13 @@ static void ipa_hardware_config(struct ipa *ipa, con=
st struct ipa_data *data)
>  		iowrite32(1, ipa->reg_virt + reg_offset(reg));
>  		iowrite32(0, ipa->reg_virt + reg_offset(reg));
> =20
> +		/* The vendor stack enables both the core and the 2x DCMP
> +		 * clock here, i.e. it writes 0x11 rather than 0x01.
> +		 */
>  		reg =3D ipa_reg(ipa, COMP_CFG);
> -		iowrite32(1, ipa->reg_virt + reg_offset(reg));
> +		val =3D reg_encode(reg, COMP_CFG_ENABLE, 1);
> +		val |=3D reg_encode(reg, IPA_DCMP_FAST_CLK_EN, 1);
> +		iowrite32(val, ipa->reg_virt + reg_offset(reg));
> =20
>  		ipa_hardware_config_bcr(ipa, data);

[Severity: Medium]
Should this IPA v2.x branch also call ipa_hardware_config_timing(ipa)
before returning?

COMP_SW_RESET resets COUNTER_CFG.AGGR_GRANULARITY to 0 (31.25 us instead of
500 us), yet ipa_data-v2.5.c and ipa_data-v2.6L.c enable aggregation on
IPA_ENDPOINT_AP_LAN_RX with aggr_time_limit =3D 500, which
aggr_time_limit_encode() converts to 1 tick assuming COUNTER_CFG was
programmed.  COUNTER_CFG is defined in both v2.5 and v2.6L register tables,
so skipping ipa_hardware_config_timing() misconfigures the aggregation
timeout by 16x.

[ ... ]

> @@ -672,6 +712,14 @@ static int ipa_firmware_load(struct device *dev)
>  }
> =20
>  static const struct of_device_id ipa_match[] =3D {
> +	{
> +		.compatible	=3D "qcom,msm8996-ipa",
> +		.data		=3D &ipa_data_v2_5,
> +	},
> +	{
> +		.compatible	=3D "qcom,msm8953-ipa",
> +		.data		=3D &ipa_data_v2_6L,
> +	},
>  	{
>  		.compatible	=3D "qcom,msm8998-ipa",
>  		.data		=3D &ipa_data_v3_1,

[Severity: High]
Now that IPA v2.5 and v2.6L can probe and use the BAM backend, does
bam_trans_commit() in drivers/net/ipa/bam.c leak the transaction on DMA
prep or submit failure?

drivers/net/ipa/bam.c:bam_trans_commit() {
	...
		desc =3D dmaengine_prep_slave_single(channel->dma_chan, addr, len,
						   direction, dma_flags);
		if (!desc) {
			dev_err_ratelimited(...);
			return;
		}
	...
		desc->cookie =3D dmaengine_submit(desc);
		if (dma_submit_error(desc->cookie)) {
			dev_err_ratelimited(...);
			return;
		}
}

Because bam_prep_slave_sg() allocates with GFP_NOWAIT, prep failure under
memory pressure hits the bare return without calling ipa_trans_complete()
or ipa_trans_free().  That permanently leaks the ipa_trans reference,
tre_avail budget, DMA mapping, and skb or RX page, and repeated failures
exhaust tre_avail and stall the channel.

[Severity: Medium]
On a BAM RX DMA error, does bam_rx_result_callback() in
drivers/net/ipa/bam.c pass up to 32 KB of uninitialized page memory to
ipa_endpoint_trans_complete()?

When result->result !=3D DMA_TRANS_NOERROR, bam_rx_result_callback() leaves
trans->len at the full RX buffer size (allocated without __GFP_ZERO in
ipa_endpoint_replenish_one()) and bam_rx_last_result_callback() calls
ipa_trans_complete() without setting trans->cancelled =3D true.
ipa_endpoint_trans_complete() then parses or builds an skb from the
unzeroed buffer.

[Severity: High]
Can QMI filter-rule installation race with modem SSR crash handling on the
unsynchronized IPA_ENDPOINT_AP_COMMAND_TX channel?

CPU0 (QMI workqueue)              CPU1 (SSR notifier)
ipa_server_install_filter_rule()  ipa_modem_crashed()
  ipa_table_install_filter_rules()  ipa_table_reset()
    ipa_cmd_trans_alloc()             ipa_cmd_trans_alloc()
      read trans_info->free_id          read same free_id
      memset(trans, 0, ...)             memset(trans, 0, ...)  <-- corrupts
      sg_pool alloc (unlocked)          sg_pool alloc (unlocked)

Neither path locks IPA_ENDPOINT_AP_COMMAND_TX or quiesces QMI before SSR
runs ipa_table_reset(), ipa_endpoint_modem_exception_reset_all(), and
ipa_mem_zero_modem().  Concurrent callers get the same ipa_trans slot and
overlapping sg_pool/cmd_pool buffers, corrupting active DMA descriptors,
completions, and refcounts.

[Severity: High]
Can an unprivileged local user overwrite the IPA v2.x hardware filter
tables through ipa_server_install_filter_rule() in drivers/net/ipa/ipa_qmi.=
c?

Any unprivileged process in init_net can open an AF_QIPCRTR socket and send
messages to IPA_HOST_SERVICE_SVC_ID.  ipa_server_install_filter_rule() only
checks ipa->version and never verifies that sq->sq_node matches
ipa_qmi->modem_sq.sq_node, allowing unprivileged users to redirect or drop
other users' cellular uplink traffic and trigger the AP_COMMAND_TX race
above.

[Severity: High]
Do the u8 QMI_DATA_LEN fields in drivers/net/ipa/ipa_qmi_msg.h cause
out-of-field 4-byte accesses and break QMI filter installation on IPA v2.x?

qmi_encode() and qmi_decode() in drivers/soc/qcom/qmi_encdec.c always
memcpy() sizeof(u32) bytes for QMI_DATA_LEN fields, but
filter_spec_list_len, filter_handle_list_len, and filter_index_list_len are
declared as u8.  In ipa_server_filter_notif(), reading 4 bytes at
filter_index_list_len spills into filter_index_list[0].filter_handle (set
to 1), producing a length > IPA_QMI_MAX_FILTERS and failing unconditionally
with -EINVAL; similarly qmi_decode() overwrites the first byte of
filter_spec_list[0].

Also, ipa_server_install_filter_rule() and ipa_server_filter_notif() pass
sizeof(rsp) and sizeof(notif) (520 bytes) as max_msg_len, which is smaller
than the encoded wire size for 64 filters (523 and 528 bytes) and fails
with -ETOOSMALL.

[Severity: Medium]
Does ipa_table_install_filter_rules() in drivers/net/ipa/ipa_table.c leak
replaced DMA buffers and return a non-negative status on error?

When ipa_cmd_trans_alloc() fails for the route table update, jumping to
out_power_put skips freeing old_virt[0..1] and dl_old_virt even though the
new buffers have already replaced them in struct ipa.  In addition, the
dma_alloc_coherent() failure branches jump to err_free without setting
ret =3D -ENOMEM, returning the stale non-negative pm_runtime_get_sync()
result instead.

[Severity: Medium]
Does ipa_mem_init() in drivers/net/ipa/ipa_mem.c leak
ipa->system_window_page and its IOMMU mapping on probe failure?

Once IPA_V2_SYSTEM_WINDOW is mapped for IPA v2.x, subsequent error paths
(such as platform_get_resource_byname(), memremap(), or ipa_imem_init()
failing) return directly or jump to err_unmap without unmapping
IPA_V2_SYSTEM_WINDOW or freeing the 1 MiB allocation.  On retry or rebind,
iommu_map() at the fixed IPA_V2_SYSTEM_WINDOW IOVA then fails with -EEXIST.

[Severity: Medium]
Can ipa_uc_check_ready() in drivers/net/ipa/ipa_uc.c leak the runtime PM
reference taken by ipa_uc_power() and race on ipa->uc_loaded?

CPU0 (ipa_setup)                  CPU1 (SSR / ipa_isr_thread)
                                  ipa_uc_power()
                                    pm_runtime_get_sync(dev)
                                    ipa->uc_powered =3D true
ipa_uc_check_ready()
  response =3D=3D INIT_COMPLETED
  ipa->uc_loaded =3D true
                                  ipa_uc_response_hdlr()
                                    if (ipa->uc_loaded)
                                      break;  <-- PM ref leaked

Because ipa_uc_check_ready() sets ipa->uc_loaded without checking
ipa->uc_powered or calling pm_runtime_put_autosuspend(), the proxy PM
reference stays held until driver removal, blocking runtime suspend.
Without synchronization on ipa->uc_loaded, both contexts can also observe
it false and call ipa_power_retention() and ipa_qmi_signal_uc_loaded()
twice.

[Severity: Medium]
Can ipa_remove() free struct ipa while an IPA v2.x uC interrupt or QMI
callback registers a new rmnet_ipa0 netdev?

CPU0 (ipa_remove)                 CPU1 (ipa_isr_thread / QMI)
ipa_modem_stop(ipa)
  modem_state =3D STOPPED
                                  ipa_uc_response_hdlr()
                                    ipa_qmi_signal_uc_loaded()
                                      ipa_qmi_ready()
                                        ipa_modem_start()
                                          register rmnet_ipa0
ipa_teardown(ipa)
  ipa_interrupt_uc_quiesce()
  ipa_qmi_teardown()
...
kfree(ipa)                        <-- netdev holds dangling priv->ipa

Quiescing uC IRQs and tearing down QMI before calling ipa_modem_stop()
would prevent a netdev from being registered with a dangling priv->ipa
pointer and triggering a use-after-free on later netdev operations.

[Severity: Low]
This patch adds qcom,msm8996-ipa and qcom,msm8953-ipa to ipa_match[] before
the dt-bindings patch updates
Documentation/devicetree/bindings/net/qcom,ipa.yaml, and even after that
follow-up patch the schema still omits dmas and dma-names while keeping
additionalProperties: false.  Since bam_channel_init_one() requests those
BAM DMA channels by name from DT, IPA v2.x device tree nodes fail
make dtbs_check.

> diff --git a/drivers/net/ipa/ipa_sysfs.c b/drivers/net/ipa/ipa_sysfs.c
> index 8b805a9d49e61..b78683777f231 100644
> --- a/drivers/net/ipa/ipa_sysfs.c
> +++ b/drivers/net/ipa/ipa_sysfs.c
> @@ -13,6 +13,12 @@
>  static const char *ipa_version_string(struct ipa *ipa)
>  {
>  	switch (ipa->version) {
> +	case IPA_VERSION_2_0:
> +		return "2.0";
> +	case IPA_VERSION_2_5:
> +		return "2.5";
> +	case IPA_VERSION_2_6L:
> +		return "2.6L";

[ ... ]

> +	if (!endpoint ||
> +	    (ipa->version <=3D IPA_VERSION_2_6L && !endpoint->config.checksum))
> +		return "MAP";

[Severity: Low]
Should Documentation/ABI/testing/sysfs-devices-platform-soc-ipa be updated
to document the new "MAP" value for feature/rx_offload and
feature/tx_offload, as well as the non-integer "2.6L" suffix for version?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D14
