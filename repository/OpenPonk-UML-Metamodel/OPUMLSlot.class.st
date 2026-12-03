"
A Slot designates that an entity modeled by an InstanceSpecification has a value or values for a specific StructuralFeature.
"
Class {
	#name : 'OPUMLSlot',
	#superclass : 'OPUMLElement',
	#instVars : [
		'values',
		'owningInstance',
		'definingFeature'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'accessing' }
OPUMLSlot >> definingFeature [
	"The StructuralFeature that specifies the values that may be held by the Slot."
	^ definingFeature
]

{ #category : 'accessing' }
OPUMLSlot >> definingFeature: aStructuralFeature [
	"The StructuralFeature that specifies the values that may be held by the Slot."
	definingFeature := aStructuralFeature
]

{ #category : 'initialization' }
OPUMLSlot >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLSlot >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Slot put: self.
]

{ #category : 'accessing' }
OPUMLSlot >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self values do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLSlot >> owningInstance [
	"The InstanceSpecification that owns this Slot."
	^ owningInstance
]

{ #category : 'accessing' }
OPUMLSlot >> owningInstance: anInstanceSpecification [
	"The InstanceSpecification that owns this Slot."
	| anOldOwningInstance |
	anOldOwningInstance := owningInstance.
	owningInstance := anInstanceSpecification.
	(OPUMLToOneLink on: self identity slot: #owningInstance:)
		oppositeToMany: #slots;
		updateFrom: anOldOwningInstance to: owningInstance
]

{ #category : 'accessing' }
OPUMLSlot >> values [
	"The value or values held by the Slot."
	^ values ifNil: [ values := (OPUMLToManyLinks on: self identity) slotSelector: #values; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLSlot >> values: aValueSpecification [
	"The value or values held by the Slot."
	self values replaceAllWith: aValueSpecification
]
