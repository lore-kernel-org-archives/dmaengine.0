Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345366;
	b=L8MTq2CzRltfsaEc3hzzTcVgyLFhSEptVJEC50NIAXcQpbArrhKs+B72UCcQGgpOrFOe
	 3v2xVTZVLRYzQia4KVCxqf/+v5AG/eLLYTPPUop8VGNNdtydQ2BR06VjE0kMiOaVZgjvZ
	 GM5Td45M2axr7NXmowFljB2WTBdle+MeJUYI/9IPzIn/r4Gkxak/XvlwfZqYUmbCalFBI
	 gaEP7GE5PUb+R8RtBiQ/ZWyLYogUhzF4dXWLfG6lZSXJYaW/5tp+MwDw5R9Y2BD2ZjSNH
	 7ca82qShF2yjr+2n4tUu5p+WWKdUWe4uC9rA6SXEyZTglCP7iStSLo/5ErYX8R4VLDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345366;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6TgN4hWBZnb4WbTq7Hucc41ThgvQCO356eaph0ZYf0g=;
	b=KPGSRW2vLmTK2crPbsbW1ghWBhQOlC9Pbko/6A0ubzAygLlzreYHf7hm+Pfs9zArK46z
	 D3DD26lx2naP6C6tx/8+cP5/+LI9Y4FCFIUA/m9MiISG2fJo1+oXZ6LpekVO/S0NNX25p
	 ORtn+2M5urPGCGK8q8cZsUKltWuW+WSB8cRMHlM13uP8h+7jsRgP0LIB4IgRm/1dflpIe
	 La1m1+W647cazFuVX4hQHz98ygsDCO5w0q3sLeRJDCTLZxQSzE9GpVR387Xvrrnm1SdhI
	 Osn2i6RBn0zf81eOrbbt3eOpUhpw3H7+xiuCRC11Exr72z+u4naYYYuqFvns9W5zpdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=avYASg2c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012033.outbound.protection.outlook.com [52.101.66.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DAD606A31D;
	Tue, 15 Dec 2026 14:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=avYASg2c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBi35RbktgID2/qbBy4WScQxSWTHnpFWjNvbMGarEgglVyS3S914Aktsz74Ch6XYaUzJmhSXGYXjaTDD6hWMvfozoubn9pLqtDLBKhlaksJNlt3WEGZG6hq2XKfUL6o0pHMfoqc+WVMgaUv8JhSNt6F+Kl7Wyxx/uxdqDocnwSex0LEQQSZtlWxol7mUBMMFPSfUlLESmAG262N8pjK523PeRzUv49D3WMe7p+WJb9+d4+cM/WbmsaaDMt2qbIch+UM0WlB1fBlrO9xD/sJz/pWvk6fqweSk1Yx9TtoatlL4PEwCZIHhiFbROq9o4mfjZRSSwSmh3d/8n/oL4gvK0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6TgN4hWBZnb4WbTq7Hucc41ThgvQCO356eaph0ZYf0g=;
 b=tE8bm2bTXKhsrWLJDn45O/Z7x9bmXg5SX3li4TjAP03UTed3dEb8V6sjcVHOiIB59SQQmBStiueas79X3UUZmTmfPR7YeHm4E1BTQ+bb9AHEYzhMG4prXE4DcnmY7ZdO03Y76T65CKMJsydd2f52dU/v0x9QN2UMJ9+SqrlfMQjozIr7TXAHsARqjUhFoQQxDZgWVVoRuXzadcafYkngOsnnWsHT5E/IjzUO40FJb+7WzMf3ivFZ2xpta3iJLHce7/1h9sUtX44maPh4l7GaMdVjKKT/bO/1a1h+Zm765YPFYBt+BPdJE8zEDSK6Bh+XS4MkQ5jFTLkuEDjEBZhtSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6TgN4hWBZnb4WbTq7Hucc41ThgvQCO356eaph0ZYf0g=;
 b=avYASg2c6UCJcKi9YO4q7ebH5iitkXtXquclq5b356ash76rdutCwO3reX3inZ2hLZ8m7SdOd1hOTn40VnNEslLGT0IL0m3FGovMTZchdyNjTPyWV3XQEbStAeBnYP5oM/7Vv5T02ol7RUjS+Qn//ROm0GQPJicVI++xGGnBFzDpLW/a+CjuvxenieHwGjJvuY+Yzu6Kq51zj7L9e+NWWeZ+3akAs6NJepaxqcfK2tGKhc9IFuVHrgia0T87VaNLRJBIl5huSDj7MLR0nJ8bA28Kir0q8jcAKVV65schDBr5G36rl5b1efhTm2alD2ENQxNHI2goL+JpJjwr/TeYVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8528.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:36:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:36:01 +0000
From: Frank.Li@oss.nxp.com
Subject: [PATCH v2 0/3] dmaengine: generalize dmaengine_prep_rio_sg() as
 dmaengine_prep_slave_sg_context()
Date: Tue, 15 Dec 2026 09:35:48 -0500
Message-Id: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEVQIWsC/zWNQQqDMBBFryKzbooJJtWueo8iJRmnOoUaSWywi
 HevWlw+eP/9GSIFpgjXbIZAiSP7fgV1ygA727ckuFkZVK6MlLkWgf0jtsKisVRW9oJSwyoPgZ4
 87aF7/ef4cS/CcVtvRsdx9OG7PyW5eUfUHNEkRS4c6sIVrimx0rd+Gs7o31Avy/IDpgw6OKwAA
 AA=
X-Change-ID: 20261105-rio_sg-ac6ae89a7c15
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, 
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>
Cc: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sound@vger.kernel.org, imx@lists.linux.dev, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345356; l=1838;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=hFp20AUvmlrSsrfEobJaTm6859uZRDXU6MALTOgdnZQ=;
 b=J5YusECBF+w6QVaNXNM7J+Yop/tnrI7NX19EyU4XM/w4OSnfO2LvEFJFyuEFoRke6otfnd4M8
 eFeNlsLtnGmCle20DiJFUjLX4bvXLj5LgwDcqJPUyIUgNBwo5OGsDKg
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH1PEPF00013301.namprd07.prod.outlook.com
 (2603:10b6:518:1::f) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8528:EE_
X-MS-PublicTrafficType: Email
client-request-id: 649e5fd7-9c2b-44d5-a5f5-40bd2446ec54
request-id: 92fd6b10-57c7-419d-319b-08df5ab8bdbd
X-MS-Office365-Filtering-Correlation-Id: 92fd6b10-57c7-419d-319b-08df5ab8bdbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|366016|19092799006|18002099003|921020|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	wdV0+jyYP4P+Ul8v8PXqXCi8bNQZAzoIsRrPFL4A/aegmflqAWbX18AOVZPNH0lkdtmT/QF754JZSeNcg3o+2YkUR5IwjM1optvGWGJAW/PPkVZAibOoehncxrt9CwkOucCvjceO2rtwieFSgIWCpI1ty3WJjwW9LLbNuDapQY0hnI0FtOhL+fbq3R2MUSddFHm2CRTPD/R+sOtRQS+ElPV2iyyKeF08HQZz8o+63+6n5tknY7GL9gYrkIXgdqUHXLzGqXNM9Q9huTGKyYDF9yBmdmJ4KA06nUkoX1Orz40zMGJjlkpTvFaPxQndUvY26wdqq4A4VpdejHibE4NjLJWaRYCvJf/fY+rDjjhBAiMWHpoFocm0GqimxguIsVe/3DCC2oXAmxcpe+6p3AfErQO47DVxZabguBaU4xzji9ceLz16YRrS7ttZ2t8/ANpfEPfoi/Mvt1QVWf6W7qQ9i5FtHPq3kZIzNgFjiK+x0AyvNiPqzugR214aKbuuBnY0dBATiq4Afc9pWPfI7Ph0rh+vT8nwijwVp6K1UQXYjVYOplPKLbT0yADjfp+AP6FRUA1LebHGW8vPtIpB3pFL1rM7zlsSO0xcAsA7jzmaMMKsWqHEXvYnI2WbX316ULy4kvUfzmdMJ86zO2ptka4EwsH9uy54tD/t4W+mq+kHTQQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(19092799006)(18002099003)(921020)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZnFRTm5USUpzRmI4THhoS1Y1bFlMWEphbmxyeFNPcHU3Z25oeTJha0FXUWpC?=
 =?utf-8?B?MkVDOFp5N2JmNWVZMmRyTHpILyswQUhFSzlrSnZHWTBac1ppQ0xtU3Z3R2Qz?=
 =?utf-8?B?TGtSbG0vYklXZy9oNTBuM0MwMTR6MVdtSGFkR1dYQk1MRDhqSGVwbFJVM01w?=
 =?utf-8?B?SzMwbXQvcVQwK1RmdStrVUhpRWx1Y3RRQUE0TkxFSEl6WG54MGt5eVNrVXc3?=
 =?utf-8?B?ZmROTXBpWDQyeE1rRmx6ajBsczN3ZHRlNS9Pc3BuOXhYcDNtZnhmNEhORFVP?=
 =?utf-8?B?NFJJK0NHZUsyaXoyL1d6dWZMN0Q4T3htSWUwL3BBQjB6ZzMyM2lER1dZdzFy?=
 =?utf-8?B?N05Xd3BzMmhBeElpb3FuTDA0MkowTUNJVFpxNFF5RWNqNERRUEVyM045a3N1?=
 =?utf-8?B?UzRab29MVmc1YkU3b1VibllmeG9vckMxOXhqUGFWVU1NcjQxUjVyMUZReDlE?=
 =?utf-8?B?VW41WjVZSHp4WStXcHNra0dLYTZRdC9keUZOWEkxbm5tTHFRdFJGcHBNOE5I?=
 =?utf-8?B?dkQ0WDhzYU5TY043T1Z5Q2habzlBN0NZTHZ5N1YwVm5Ock9EVloyZ0YzZWZ6?=
 =?utf-8?B?NlFJa1ZVTjJNdFBOYmVZMzRSekF3YnBWY2hJUkhTdlJjU1NmSk9Bb3VQWGFu?=
 =?utf-8?B?cUV1bnY0UWtVNnB4RGRRcFUraTFtWTRlM0Y1QUFOZDE3dEIyZXBsMXd5RmNz?=
 =?utf-8?B?SjZ2a1VkNjN6c2xnem45U3ZwSG9ha01KR2p1OC9lUUdVK2NPMXlLSGtIRkc2?=
 =?utf-8?B?OEZ5WG8xODI3RnpwOWVVL3hURjdFMStqcWU3a2pFU3AzdWlCQTc5WkdhQnVq?=
 =?utf-8?B?UTQvYmF5a0xrellCU3NLai85OWVVV3cwNzRITGdCNFhldmNQTy9tamVWMUQy?=
 =?utf-8?B?RXg2eGVpUEtqQk9IdGNKR0daTkNValpCQjZNTHBJSThVTHZsRzRoakdMTWow?=
 =?utf-8?B?VzR1QitDL04yRFBoeHJYaTIxbnhFUU1RNGQ3ZnJmTXBaZXpXS1BLcFpxL1ZD?=
 =?utf-8?B?UXNwT2VGYVcvY2Q0N05vTUJNdWpkNGNqUWgyMmFHVVIyY01JejFJZXB1SEVD?=
 =?utf-8?B?RWtZWHhqaWpWZlRZZFRaOW1CQXVFSDcrZUM1VjFXZktEM1JlRnErcUJLQ3JP?=
 =?utf-8?B?NDAwVHl3MXM4UDZmelNyNUwzRVVHcFdjUzdpUHg1NzBMQzBtL01hWlF3ZmlJ?=
 =?utf-8?B?UFVYTDJoc1pFMGgraTM2eDFMZHhjZHpyek5rSmF6YUNRaXpDZ3B1WVJUSjBW?=
 =?utf-8?B?QmVzdnU3bCt5S1dJVXlrUlR3V09nSkp0TVAzSGhYNmwzWkRlQUYzMENRT2Zk?=
 =?utf-8?B?WjhEb3ZDS09BYk4rMkJ5MFlFWEwwQUgvY2FxR000VFJ3MTRadko0dDlCRXlR?=
 =?utf-8?B?Q1lhd2o3Q3YxWG12N21EUGdJbzZVTlFuZzlhaG9SWVFFclpDNjJLU1BDQzdl?=
 =?utf-8?B?R2RzVFovMUdSNEhRZUQ4ckM2L1MwMWxZMlUzZWhTUDlqUzJDNGMrdVpDKzVS?=
 =?utf-8?B?aFREV0t0dktDOExaOTJ3c3lZdUVEV01Ick4welNOblpWVHcyTlFHZS9KV0hE?=
 =?utf-8?B?V2FESXI4UXlHbWxqYk9pckZTb0V5WEFJMWdqQ1FZTGZuTTIxRXJLb055cDNL?=
 =?utf-8?B?bVdxQmd6aUtseDBIb09HVmptWi9UWGQwZGhnZ1NTVk9vc1dGa1hJOFVLQzE5?=
 =?utf-8?B?NzBMenNlQkRMUnI5Y0U3WG9hTFcyb1FSTitIeFFLZk41dXp2K0l4WERXdHdl?=
 =?utf-8?B?VkFmdytPT2FGT3dRanV5RFF3OHJRRzFYb21YZkptdzVRMVdkWjdCMzl4eXdM?=
 =?utf-8?B?aHp3aStBYjArMExXNkswWHlVTXJGQ2VHbXFRY0lDY2E2Q2ZRLzhnamNnQmJt?=
 =?utf-8?B?WnZxT2dYclp5K1haTTVVVE1RTmZ5SGNNYzNqMHVJQkNYL3gxcDdmMXpsMVFl?=
 =?utf-8?B?bXNHTHdBeVR5SnlwRTNWL0p6NC83dllWaGNKd3dMcHFNY3VEZHVEcFBnY2E3?=
 =?utf-8?B?aHA0NHVHN2dXZVNWcTVPYy9lWWQ1RlYyM3Q0aDJUb1JNTVdGOTlORHVHd0VH?=
 =?utf-8?B?dG9mdEw4WUE4RFdlZXUzdmxLU1dmcGh1VjJGS3lyQlh6SFdacXlmYmIwbkl2?=
 =?utf-8?B?NWQrQS96d21XdjkrV2xkWnpFdkpSYnRmN01KWjJyd0RiaFFnNXpHd1hoczlG?=
 =?utf-8?B?bmlmay9oMjZVYXZVa2crcDJaTXpiWDkzeUxucUVwbmIrV2xVbWZZRUtqZFNj?=
 =?utf-8?B?YjdVSVc0TElPS2lTLytxYWRKL3VBMWF1TDFVdTNTcG1GVHJzbS9NcTN4bGls?=
 =?utf-8?B?eFZJdkE4TWpXREhScUpzMDRiRi9zR0ZKcEN3SHYyU3ZBMVN1elFxMmFLeitx?=
 =?utf-8?Q?A7JN98XCnQoW9v+DWZT3ZtL6QfMQvKOvHey1C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92fd6b10-57c7-419d-319b-08df5ab8bdbd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:36:01.4745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: merfIyMY7g+Psz6zEY8T24oLpXq/vfnikNpYfuibdbTSsMj3dGysfeb2wWRAbOHjYTwGYAjjWfYa2H6FfhutR5LmTbqDx4JK1v6PB/BN8cFmScw0ZrCWUBVrkwvtVcO3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8528

The dmaengine_prep_rio_sg() helper was only available under
CONFIG_RAPIDIO_DMA_ENGINE and used a RapidIO-specific context pointer
type. Several drivers need to pass an opaque context to
device_prep_slave_sg() without depending on RapidIO.

This series renames dmaengine_prep_rio_sg() to
dmaengine_prep_slave_sg_context(), changes the context parameter from
'struct rio_dma_ext *' to 'void *', and removes the
CONFIG_RAPIDIO_DMA_ENGINE guard so the helper is unconditionally
available.

Existing callers (RapidIO and Xilinx AXI Ethernet) and the Spreadtrum
PCM DMA driver are updated to use the new API.

No functional change. Prepare to make struct dma_device private to the DMA
engine.

Because only 3 user, which use context when prep slave_sg. Suggest direct
go through DMA engine tree.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Changes in v2:
- remove unused variable dma_dev
- collect Mark's review-by tags
- Link to v1: https://patch.msgid.link/20261106-rio_sg-v1-0-bc54b4bd8c95@nxp.com

---
Frank Li (3):
      dmaengine/rio: rename dmaengine_prep_rio_sg() to dmaengine_prep_slave_sg_context()
      net: xilinx: axienet: use dmaengine_prep_slave_sg_context()
      ASoC: sprd: use dmaengine_prep_slave_sg_context() instead of device_prep_slave_sg()

 drivers/net/ethernet/xilinx/xilinx_axienet_main.c |  9 ++++-----
 drivers/rapidio/rio.c                             | 15 ++++++++-------
 include/linux/dmaengine.h                         |  9 +++------
 sound/soc/sprd/sprd-pcm-compress.c                |  6 +++---
 sound/soc/sprd/sprd-pcm-dma.c                     |  6 +++---
 5 files changed, 21 insertions(+), 24 deletions(-)
---
base-commit: 5a8e0bb58d3ad9c5f716e44e5d46c6b1f5dc838c
change-id: 20261105-rio_sg-ac6ae89a7c15

Best regards,
--  
Frank Li <Frank.Li@nxp.com>

