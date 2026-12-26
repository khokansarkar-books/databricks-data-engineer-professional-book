# Chapter 7: Sharing and Federating Data
# Section: Lab: share with the supplier, federate with planning > Part A: Share a gold table
# Listing 6 of the chapter, as printed.

# pip install delta-sharing
import delta_sharing

profile = "config.share"   # the credential file from the activation link
print(delta_sharing.SharingClient(profile).list_all_tables())

df = delta_sharing.load_as_pandas(
    f"{profile}#meridian_parts_share.meridian.completed_orders_by_model")
print(df.sort_values("model"))
