#!/usr/bin/env python3
"""Add/remove Brio camera scene in OBS."""

import os
import sys

from dotenv import load_dotenv
import obsws_python as obs

load_dotenv()

SCENE_NAME = os.getenv("OBS_SCENE_NAME", "Brio")
SOURCE_NAME = os.getenv("OBS_SOURCE_NAME", "Brio Camera")
DEVICE_ID = os.getenv("OBS_DEVICE_ID", "/dev/video0")


def add_camera() -> None:
    """Create scene and add Brio camera with MJPEG format."""
    ws = obs.ReqClient(
        host="localhost",
        port=4455,
        password=os.getenv("OBS_PASSWORD"),
        timeout=5,
    )

    # Create scene
    try:
        ws.create_scene(SCENE_NAME)
        print(f"Created scene '{SCENE_NAME}'")
    except Exception:
        print(f"Scene '{SCENE_NAME}' already exists")

    # Add video capture source
    try:
        ws.create_input(
            sceneName=SCENE_NAME,
            inputName=SOURCE_NAME,
            inputKind="v4l2_input",
            inputSettings={
                "device_id": DEVICE_ID,
                "input_format": 1,  # MJPEG
            },
            sceneItemEnabled=True,
        )
        print(f"Added camera '{SOURCE_NAME}' with MJPEG format")
    except Exception:
        print(f"Camera '{SOURCE_NAME}' already exists")

    # Crop and scale to fill 1920x1080 canvas
    item_id = ws.get_scene_item_id(SCENE_NAME, SOURCE_NAME).scene_item_id
    ws.set_scene_item_transform(
        SCENE_NAME,
        item_id,
        {
            "cropLeft": 50,
            "cropRight": 50,
            "cropTop": 50,
            "cropBottom": 50,
            "boundsType": "OBS_BOUNDS_SCALE_OUTER",
            "boundsWidth": 1920,
            "boundsHeight": 1080,
            "boundsAlignment": 0,
        },
    )
    print("Applied crop and scaled to fill 1920x1080")

    # Switch to the scene
    ws.set_current_program_scene(SCENE_NAME)
    print(f"Switched to scene '{SCENE_NAME}'")


def remove_camera() -> None:
    """Remove Brio scene and source."""
    ws = obs.ReqClient(
        host="localhost",
        port=4455,
        password=os.getenv("OBS_PASSWORD"),
        timeout=5,
    )

    # Remove input source first
    try:
        ws.remove_input(inputName=SOURCE_NAME)
        print(f"Removed input '{SOURCE_NAME}'")
    except Exception:
        print(f"Input '{SOURCE_NAME}' does not exist")

    # Remove scene
    scenes = ws.get_scene_list().scenes
    if not any(s["sceneName"] == SCENE_NAME for s in scenes):
        print(f"Scene '{SCENE_NAME}' does not exist")
        return

    ws.remove_scene(SCENE_NAME)
    print(f"Removed scene '{SCENE_NAME}'")


def list_sources() -> None:
    """List all inputs in OBS."""
    ws = obs.ReqClient(
        host="localhost",
        port=4455,
        password=os.getenv("OBS_PASSWORD"),
        timeout=5,
    )
    inputs = ws.get_input_list().inputs
    print("Inputs:")
    for i in inputs:
        print(f"  - {i['inputName']} ({i['inputKind']})")


def main() -> None:
    if len(sys.argv) != 2 or sys.argv[1] not in ("on", "off", "list"):
        print("Usage: uv run obs.py [on|off|list]")
        sys.exit(1)

    if sys.argv[1] == "on":
        add_camera()
    elif sys.argv[1] == "off":
        remove_camera()
    else:
        list_sources()


if __name__ == "__main__":
    main()
